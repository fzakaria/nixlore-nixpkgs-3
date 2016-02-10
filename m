From: "eduarrrd" <eduarrrd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] kdbg: init at 2.5.5
Date: Wed, 10 Feb 2016 03:27:51 +0000
Message-ID: <12915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12915
X-GitHub-Login: eduarrrd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It works in terms of functionality. However, I don't think I'm wrapping the right things since icons are missing and the open dialog pops modal dialogs about missing mimetypes. Probably a ksycoca issue? I tried looking into wrapKDEProgram but that is defined only in the docs and does not appear in the repository from what I can tell.

@ttuegel Could you take a look at this and point at what wrappers I'm missing?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12915
base-commit: 0afbe4c4d4beef803eba9c9ae614f615cc00d345
