From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Neverwinter Nights: add the game
Date: Tue, 17 Nov 2015 16:16:51 +0000
Message-ID: <10981.c157417947@nixpkgs.nixlore.dev>
In-Reply-To: <10981@nixpkgs.nixlore.dev>
References: <10981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10981#issuecomment-157417947
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One notable difference from #10006 is that this derivation uses only resources from Windows packages (extracting them). However, it does use `requireFile`, both for the source Windows package and for `binkplayer` which was disallowed to be downloaded automatically by authors.

cc @edolstra : what's your opinion on this?
