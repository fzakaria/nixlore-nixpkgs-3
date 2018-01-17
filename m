From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Skip rebuilding VirtualBox?
Date: Wed, 17 Jan 2018 16:30:03 +0000
Message-ID: <33984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33984
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
When VirtualBox is part of the system configuration, it can take a long time to build from source. When one of the dependencies is updated, it's rebuild, but what is a good way or perhaps workflow to only rebuild VirtualBox when I actually want to. I haven't wanted to upgrade VirtualBox for a long time.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/33984
