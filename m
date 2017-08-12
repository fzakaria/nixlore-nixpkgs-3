From: "grantwwu" <grantwwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix #27757: Make Deluge only available under Python 2
Date: Sat, 12 Aug 2017 03:39:37 +0000
Message-ID: <27972.c321955036@nixpkgs.nixlore.dev>
In-Reply-To: <27972@nixpkgs.nixlore.dev>
References: <27972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27972#issuecomment-321955036
X-GitHub-Login: grantwwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I still got the Gtk-Warning.  I'm not 100% sure what the app is supposed to look like - I'll install Deluge from apt to check.

Also, please don't merge this yet, the Deluge devs actually told me that Deluge ought to be built against a 1.0.x series version of libtorrentRasterbar.
