From: "maxigit" <maxigit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: services.httpd.phpOptions doesn't seem to work.
Date: Sun, 01 Feb 2015 21:21:16 +0000
Message-ID: <6089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6089
X-GitHub-Login: maxigit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm using 14.12 and try to enable APC by using services.httpd.phpOptions. According to the code it's supposed to generate a php.ini by appending the content of this variable to php-recommended.ini.

I can't see any php.ini generated. Am I missing something ?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/6089
