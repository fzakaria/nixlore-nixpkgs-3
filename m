From: "Siva2308" <Siva2308@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Is there any option to fix CVE-2017-12629 without upgrading the elastic search in my project
Date: Tue, 30 Oct 2018 06:52:39 +0000
Message-ID: <49435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49435
X-GitHub-Login: Siva2308
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I have elastic search 5.6.9 in my application which uses lucene 6.6.1 which has CVE-2017-12629 I could not upgrade elastic search to 6.x due to various reasons.

How can I solve the problem without upgrading the elastic search

We tried to use the lucene 6.6.2 jars instead of 6.6.1 in our elasticsearch dependencies.
But the elastic search server startup has failed with the version check and there are other dependencies on the lucene version in es code.

I need a way to solve this problem without upgrading the elastic search version


### Steps to reproduce



## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/49435
