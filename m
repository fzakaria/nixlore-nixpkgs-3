From: "ocharles" <ocharles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dropbox/unfree ATI drivers: Segementation fault
Date: Tue, 16 Feb 2016 08:59:18 +0000
Message-ID: <12893.c184584331@nixpkgs.nixlore.dev>
In-Reply-To: <12893@nixpkgs.nixlore.dev>
References: <12893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12893#issuecomment-184584331
X-GitHub-Login: ocharles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, it seems that I made a bad assumption - that `unstable` would have your patch. According to `nixos/nixpkgs-channels`, it still hasn't reached `unstable`, even after 25 days :/. I'm rebuilding from `master` now, and hopefully working graphics drivers should get this working...
