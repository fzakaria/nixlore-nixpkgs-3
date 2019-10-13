From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lightdm: do not lock up with plymouth
Date: Sun, 13 Oct 2019 20:13:33 +0000
Message-ID: <71061.c541454475@nixpkgs.nixlore.dev>
In-Reply-To: <71061@nixpkgs.nixlore.dev>
References: <71061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71061#issuecomment-541454475
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@worldofpeace hmm, could have something to do with the lightdm greeter sticking around while gdm's greeter gets reaped while not in use? Just spitballing though, I mean the display-manager service sticks around in both cases so...
