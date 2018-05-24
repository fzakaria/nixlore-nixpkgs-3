From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ssh: remove DSA key support by default
Date: Thu, 24 May 2018 16:33:05 +0000
Message-ID: <41033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41033
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As discussed in https://github.com/NixOS/nixpkgs/pull/40686, DSA keys have been deprecated in OpenSSH for quite some time. I'm voting for not supporting them anymore by default. Using the options added in https://github.com/NixOS/nixpkgs/pull/40686, people can easily reenable support if they need to.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/41033
