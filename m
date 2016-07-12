From: "RamKromberg" <RamKromberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geany-with-vte: fix desktop shortcut and man pages
Date: Tue, 12 Jul 2016 23:26:05 +0000
Message-ID: <16759.c232211844@nixpkgs.nixlore.dev>
In-Reply-To: <16759@nixpkgs.nixlore.dev>
References: <16759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16759#issuecomment-232211844
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Any reason this is held back? Unless I'm missing something, it's really a trivial change. geany-with-vte always depends on a local geany install so linking to the store directory is completely safe. 

Right ?
