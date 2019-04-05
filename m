From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpv: patch libarchive locale handling
Date: Fri, 05 Apr 2019 20:41:41 +0000
Message-ID: <58993.c480415350@nixpkgs.nixlore.dev>
In-Reply-To: <58993@nixpkgs.nixlore.dev>
References: <58993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58993#issuecomment-480415350
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Upstream currently relies on the system having a "C.UTF-8" locale for libarchive, which NixOS does not have.

Hmm, aren't there patches in staging and 19.03 staging that would fix this?
Pretty sure we have that now.
