From: "RamKromberg" <RamKromberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP]libsoup: 2.54.1 -> 2.55.90 & vala_0_23 -> vala_0_32
Date: Tue, 23 Aug 2016 02:34:17 +0000
Message-ID: <17904.c241610149@nixpkgs.nixlore.dev>
In-Reply-To: <17904@nixpkgs.nixlore.dev>
References: <17904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17904#issuecomment-241610149
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm honestly not too familiar with their tagging conventions.

It was listed both in https://github.com/GNOME/libsoup/releases and at http://ftp.gnome.org/pub/GNOME/sources/libsoup/ like every other release so...

Also, in the 2.53 branch the .9x were the latest: http://ftp.gnome.org/pub/GNOME/sources/libsoup/2.53/

The only commit that seemed to change anything significantly was: _https://github.com/GNOME/libsoup/commit/205342c243ae68e3f96b6cee2a280c302f6bbc8d_. And it looks like a security suite default following best practice... Well, maybe someone running a web-server will know better? Either way, they say it's the norm.
