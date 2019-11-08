From: "pstn" <pstn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Not allowed to have a loginless system
Date: Fri, 08 Nov 2019 09:45:53 +0000
Message-ID: <73003.c551474056@nixpkgs.nixlore.dev>
In-Reply-To: <73003@nixpkgs.nixlore.dev>
References: <73003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73003#issuecomment-551474056
X-GitHub-Login: pstn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Setting a password would certainly be a possibility, but somewhat (for lack of a better word) really lame.
Having slept a night over it, I propose `users.disableSanityChecks`, that disables all the assertions at the bottom. I can see scenarios where two users with the same uid could be wanted. I want my unixoid to always give me enough rope to shoot myself in the leg.
