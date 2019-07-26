From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtbase: Fix paths returned by qmake -query
Date: Fri, 26 Jul 2019 15:00:33 +0000
Message-ID: <57097.c515487838@nixpkgs.nixlore.dev>
In-Reply-To: <57097@nixpkgs.nixlore.dev>
References: <57097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57097#issuecomment-515487838
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm that reverting this merge atop current master fixes the build of `qt5Full` (tried just locally).
