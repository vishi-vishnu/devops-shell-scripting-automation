# DevOps Shell Scripting Automation Projects

Real-time Bash automation scripts built to streamline cloud resource auditing and repository access management.

---

## 1. AWS Resource Usage Tracker (`aws-resource-tracker/`)
A shell script that audits active AWS resources (**S3 buckets, EC2 instances, Lambda functions, and IAM users**) and parses the JSON output using `jq` for clean reporting.

### Local Cloud Emulation (Docker + LocalStack)
Instead of hardcoding local endpoints inside the script, this project uses **LocalStack** running in a **Docker** container to emulate AWS services locally. By exporting `AWS_ENDPOINT_URL`, the script remains 100% production-ready and compatible with both live AWS environments and local Docker emulators.

### Prerequisites
* `aws-cli`
* `jq` (`sudo apt install jq -y`)
* `docker` (for running LocalStack locally)

### How to Run Locally with LocalStack
1. **Start LocalStack in Docker:**
   ```bash
   docker run -d --name localstack -p 4566:4566 -e LOCALSTACK_AUTH_TOKEN="<your-token>" localstack/localstack
   ```
2. **Configure dummy AWS credentials & endpoint:**
   ```bash
   aws configure # Enter 'test' for keys, 'us-east-1' for region, 'json' for output
   export AWS_ENDPOINT_URL="http://localhost:4566"
   ```
3. **Execute the script:**
   ```bash
   chmod +x aws_resource_tracker.sh
   ./aws_resource_tracker.sh
   ```
4. **Automate with Cron (Optional):**
   ```bash
   0 18 * * * AWS_ENDPOINT_URL=http://localhost:4566 /path/to/aws_resource_tracker.sh >> /path/to/resourceTracker 2>&1
   ```

---

## 2. GitHub Repository Collaborator Auditor (`github-api-integration/`)
A Bash script integrating with the **GitHub REST API** (`curl` + `jq`) to list all users who have read (`pull`) access to a specific repository within a GitHub Organization—useful for access audits and offboarding workflows.

### Key Features
* **Input Validation (`helper` function):** Validates command-line arguments before making API calls and outputs clear usage instructions if arguments are missing.
* **Secure Authentication:** Reads GitHub credentials dynamically from environment variables rather than hardcoding tokens.

### Prerequisites
* `curl`
* `jq`

### How to Run
1. **Export your GitHub username and Personal Access Token (classic):**
   ```bash
   export username="<your-github-username>"
   export token="<your-github-pat>"
   ```
2. **Execute the script with Organization Name and Repository Name:**
   ```bash
   chmod +x list-users.sh
   ./list-users.sh <REPO_OWNER> <REPO_NAME>
   ```
