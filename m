From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fondo, notes-up: init
Date: Fri, 22 Feb 2019 18:40:57 +0000
Message-ID: <56172.c466501885@nixpkgs.nixlore.dev>
In-Reply-To: <56172@nixpkgs.nixlore.dev>
References: <56172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56172#issuecomment-466501885
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for hijacking this a bit, but just FYI for anyone with this sort of issue:

Simply adding `pantheon.contractor.enable = true;` seems to have done the trick, no more crashing and doesn't seem to be intrusive or require full buy-in.  But I wouldn't expect too much re:functionality since it likely is meant for other components too.  Anyway, thanks!
