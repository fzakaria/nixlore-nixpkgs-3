From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome3.mutter: fix segfault in dri_flush_front_buffer()
Date: Tue, 03 Sep 2019 13:18:19 +0000
Message-ID: <67986.c527454401@nixpkgs.nixlore.dev>
In-Reply-To: <67986@nixpkgs.nixlore.dev>
References: <67986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67986#issuecomment-527454401
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have applied this patch two days ago and Mutter hasn't crashed since. I guess that NixOS 19.09 will probably not ship with GNOME 3.34, so it would be nice to have this fix in 19.09.

That is true, we'd have to work at super-human speed for that to even happen (plus branch of is actually two days before the release)
