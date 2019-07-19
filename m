From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xdg: add portal option
Date: Fri, 19 Jul 2019 23:22:45 +0000
Message-ID: <64575.c513409960@nixpkgs.nixlore.dev>
In-Reply-To: <64575@nixpkgs.nixlore.dev>
References: <64575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64575#issuecomment-513409960
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this PR is the subject of some discussion as it increased the base disk image a good bit, notably including flatpak. I don't have an exact diff, but the closure of xdg-desktop-portal is 604M.
