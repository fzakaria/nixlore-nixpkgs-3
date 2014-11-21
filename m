From: "eduarrrd" <eduarrrd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Nvidia drivers update
Date: Fri, 21 Nov 2014 23:10:38 +0000
Message-ID: <5070.c64052686@nixpkgs.nixlore.dev>
In-Reply-To: <5070@nixpkgs.nixlore.dev>
References: <5070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5070#issuecomment-64052686
X-GitHub-Login: eduarrrd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It all comes down to this: If possible, the users hardware should be supported. Example: GTX980(M).

Compare 340.xx, LTS, https://devtalk.nvidia.com/default/topic/786980
with 343.xx, official, STS?, https://devtalk.nvidia.com/default/topic/776025
with 346.xx, beta, https://devtalk.nvidia.com/default/topic/788791

So, which of those should we support? Should the user be forced to use the vesa driver (nouveau isn't up to speed yet) because their device is too new? On the other hand, should someone whose requirements are perfectly met and whose experience can only become worse be forced to upgrade to potentially less stable driver?
