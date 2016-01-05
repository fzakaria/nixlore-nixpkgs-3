From: "vkleen" <vkleen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Postfix configuration options
Date: Tue, 05 Jan 2016 11:16:29 +0000
Message-ID: <12155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12155
X-GitHub-Login: vkleen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patch adds two configuration options to the postfix service:
- enableSmtp allows users to disable SMTP in master.cf (This is actually useful for my local setup)
- transport allows users to add transport maps

I am actively using this setup for my e-mail, so it is reasonably well tested.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12155
base-commit: 74df3be4472bd7c7e28c655cf5ea58110327734c
