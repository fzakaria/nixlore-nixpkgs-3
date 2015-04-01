From: "onetom" <onetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Make `ec2.metadata = true` by default
Date: Wed, 01 Apr 2015 10:14:06 +0000
Message-ID: <7115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7115
X-GitHub-Login: onetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As suggested by @rbvermaa this option could be true by default. It isn't clear that this option is needed as it isn't documented anywhere.

It's useful because `awcli` or any custom developed services could automatically query http://169.254.169.254/latest/meta-data/iam/security-credentials/ for AWS credentials.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/7115
