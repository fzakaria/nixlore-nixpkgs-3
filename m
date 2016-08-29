From: "the-kenny" <the-kenny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: services.nginx: Use $scheme for globalRedirect.
Date: Mon, 29 Aug 2016 00:06:04 +0000
Message-ID: <18071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18071
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Right now the nginx service does prepend `http` or `https` (depending on `enableSSL`) to the value of `globalRedirect`. Nginx supports the `$scheme` variable to automatically use whatever the current context uses. Is there any reason why we're not using it?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/18071
