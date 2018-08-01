From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3b: separate wrapper derivation to easily override cdrtools (e.g. with cdrkit)
Date: Wed, 01 Aug 2018 17:05:51 +0000
Message-ID: <44268.c409648499@nixpkgs.nixlore.dev>
In-Reply-To: <44268@nixpkgs.nixlore.dev>
References: <44268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44268#issuecomment-409648499
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In my experience cdrtools is a superior tool to cdrkit for writing DVDs and CDs, so I would like to *not* see this merged. 

In fact, I think cdrkit wasted a couple of CDs and DVDs whereas cdrtools has never failed. 

Having both on PATH is a reasonable option (disk space is cheap, wasted time on a broken CD is not). 

If it uses cdrkit for Blueray only (if that's the only option) then that's fine, but let's not throw out a program that actually works (cdrtools).
