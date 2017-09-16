From: "Sophia-Gold" <Sophia-Gold@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: X Windows freezes on launch since upgrading to 17.03
Date: Sat, 16 Sep 2017 21:19:39 +0000
Message-ID: <29290.c329995536@nixpkgs.nixlore.dev>
In-Reply-To: <29290@nixpkgs.nixlore.dev>
References: <29290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29290#issuecomment-329995536
X-GitHub-Login: Sophia-Gold
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ugh, I feel silly. I'm pretty sure that line is exactly it :woman_facepalming: 

Furthermore, I'm pretty sure it should be `services.xserver.displayManager.sessionCommand.lib.mkAfter` rather than simply `services.xserver.lib.mkAfter`. I'm not sure where I copied it from. 

Can you advise on the proper syntax as well as whether I need to set other `sessonCommands`? It's not covered in the X Windows section of the manual so this is one of many times I wish the wiki was still extant.
