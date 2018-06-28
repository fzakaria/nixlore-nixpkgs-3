From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Firefox 61
Date: Thu, 28 Jun 2018 11:52:06 +0000
Message-ID: <42631.c401008919@nixpkgs.nixlore.dev>
In-Reply-To: <42631@nixpkgs.nixlore.dev>
References: <42631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42631#issuecomment-401008919
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should do it. I am still looking for a more proper fix in the mozillas build system that we can upstream. IMO they are missing an pkg-config call for `gio-unix-2.0`.

@GrahamcOfBorg build firefox
