From: "mboes" <mboes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] terraform: fixup provider, provisioner binaries names.
Date: Thu, 21 Apr 2016 22:23:40 +0000
Message-ID: <14879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14879
X-GitHub-Login: mboes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build for some reason produces binaries with the wrong name.
Terraform expects all its plugins to have a name of the form
`terraform-TYPE-NAME`. So we add the `terraform-` prefix manually.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14879
base-commit: ed9e0b960e25fff36fdab05a51ec1dd6c6e30e0b
