From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: keepalived: Add -D flag to keepalived module
Date: Wed, 24 Jan 2018 16:33:35 +0000
Message-ID: <34234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34234
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Verbose logging is controlled via a command line flag, which is currently not exposed in the module. I propose we add a flag named `verbose`, which when true passes the -D flag to keepalived.

Issue exists in master.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/34234
