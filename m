From: "tailhook" <tailhook@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] my-env: Preserve http_proxy and ftp_proxy variables
Date: Sat, 12 Jul 2014 19:55:07 +0000
Message-ID: <3257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3257
X-GitHub-Login: tailhook
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That variables are there to make build environment more pure. But they are not
needed for `myEnvFun`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/3257
base-commit: e57249ab20f01041628842ea1d84eae15fa75dc8
