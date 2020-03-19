From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Gnome 3.36
Date: Thu, 19 Mar 2020 14:56:44 +0000
Message-ID: <81626.c601225907@nixpkgs.nixlore.dev>
In-Reply-To: <81626@nixpkgs.nixlore.dev>
References: <81626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81626#issuecomment-601225907
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, we should have minimal build failures now: https://hydra.nixos.org/eval/1576519?filter=x86_64-linux&compare=1575015

Fixed most things (had to use vala_0_46 a few places) some notes on the few remaining failures:
- libmodulemd already failed on merge head not sure why it says its new
- font-manager builds locally
- khal builds locally
- calls fails tests, builds locally
- didn't find anything to fix deepin packages, @romildo if you want take a look
