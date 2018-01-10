From: "harshanarayana" <harshanarayana@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Meltdown and Spectre Patches for nixOS
Date: Wed, 10 Jan 2018 06:43:38 +0000
Message-ID: <33689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33689
X-GitHub-Login: harshanarayana
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
We have a set of EC2 Instance running on AWS that are used for admin purpose that use nixOS as their base. As per the [AWS Security Bulletin](https://aws.amazon.com/security/security-bulletins/AWS-2018-013/), we are trying to patch the vulnarabilities in our system. 

This is a sort of Followup question based on #33414 #33684 and #33563 

Can someone please confirm that the AWS EC2 AMI for us-west-2 (ami-2bd87953) already includes the security patches for the items mentioned in the bulletin ?  **CVE-2017-5715, CVE-2017-5753, CVE-2017-5754**

### Steps to reproduce


## Technical details
EC2 AMI Image Used  - ami-6449f504 (Build NixOS x86_64-linux 16.09.1508.3909827 )

---
GitHub: https://github.com/NixOS/nixpkgs/issues/33689
