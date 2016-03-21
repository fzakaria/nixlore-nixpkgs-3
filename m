From: "angerman" <angerman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Let the postfix package to use be customized
Date: Mon, 21 Mar 2016 10:11:09 +0000
Message-ID: <14101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14101
X-GitHub-Login: angerman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As discussed in #14097, you might want to customize the package to set the `withXXX` flags (e.g. `withPgSQL`). Hence this patch tries to allow this in a simpler fashion and align this with the way dovecot handles the package.

cc @abbradar, @peti, @jerith666

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14101
base-commit: 1d11940aac4cdb4aa9c07593b022ad22f8b97285
