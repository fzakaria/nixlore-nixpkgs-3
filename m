From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] noti: init at 3.1.0
Date: Thu, 06 Sep 2018 20:23:45 +0000
Message-ID: <46111.c419228842@nixpkgs.nixlore.dev>
In-Reply-To: <46111@nixpkgs.nixlore.dev>
References: <46111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46111#issuecomment-419228842
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  I'm a bit iffy on the proper way to set up documentation

Most of the goPackages that manually install man pages I could find do what you do. It does seem a bit weird to me, because they end up in the bin output. Maybe they ought to have a doc output instead.
