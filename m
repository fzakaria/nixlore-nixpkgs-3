From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: plymouthd consumes 60% CPU on one core
Date: Sat, 12 Oct 2019 16:15:39 +0000
Message-ID: <71034.c541339181@nixpkgs.nixlore.dev>
In-Reply-To: <71034@nixpkgs.nixlore.dev>
References: <71034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71034#issuecomment-541339181
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd think it's worth trying to revert #70448 in that case (or just remove the plymouth stuff, in case the rest is fine). Not sure if @worldofpeace tested with plymouth?
