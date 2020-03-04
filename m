From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_php74:_7.4.2_=E2=86=92_7.4.3?=
Date: Wed, 04 Mar 2020 19:34:51 +0000
Message-ID: <81754.c594781571@nixpkgs.nixlore.dev>
In-Reply-To: <81754@nixpkgs.nixlore.dev>
References: <81754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81754#issuecomment-594781571
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like 7.4.4 is going to be released soon but since this fixes a CVE, we probably should not wait.

From the changes, only https://bugs.php.net/bug.php?id=79112 looks relevant to packaging but it does not look like we were affected.
