From: "rickynils" <rickynils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Generate /etc/passwd and /etc/group statically
Date: Mon, 02 Dec 2013 17:05:18 +0000
Message-ID: <1076.c29636220@nixpkgs.nixlore.dev>
In-Reply-To: <1076@nixpkgs.nixlore.dev>
References: <1076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1076#issuecomment-29636220
X-GitHub-Login: rickynils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra If a user runs useradd/passwd when `muatableUsers = false`, the changes will simply be overwritten on the next activation. It could be a good idea to remove the shadow package, yes. I can add that to this PR.
