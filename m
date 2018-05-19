From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Adding a deprecated notice to libgnome-keyring-X to the "Long description"
Date: Sat, 19 May 2018 20:04:22 +0000
Message-ID: <40764.c390429148@nixpkgs.nixlore.dev>
In-Reply-To: <40764@nixpkgs.nixlore.dev>
References: <40764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40764#issuecomment-390429148
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As an advice: put each expression you will update as a separate commit.

Say, if you find packages A, B and C depending on old lib, fill a commit for A, other for B and another for C, then do a PR.
