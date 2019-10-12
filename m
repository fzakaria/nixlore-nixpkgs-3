From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: plymouthd consumes 60% CPU on one core
Date: Sat, 12 Oct 2019 14:46:57 +0000
Message-ID: <71034.c541331376@nixpkgs.nixlore.dev>
In-Reply-To: <71034@nixpkgs.nixlore.dev>
References: <71034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71034#issuecomment-541331376
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess #70434 is the relevant PR if you're using gdm, and #70448 if you're using lightdm. Those specify some service dependencies between `display-manager` and `plymouth`.
