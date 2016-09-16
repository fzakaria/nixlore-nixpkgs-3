From: "nixy" <nixy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Define what unfree means
Date: Fri, 16 Sep 2016 08:13:34 +0000
Message-ID: <18557.c247543630@nixpkgs.nixlore.dev>
In-Reply-To: <18557@nixpkgs.nixlore.dev>
References: <18557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18557#issuecomment-247543630
X-GitHub-Login: nixy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, I think that unfree as defined by licenses accepted by organizations, such as the FSF and OSI, is fine. I don't think there is a much better way to categorize whether or not something is free and the existing definition should be upheld.

I would like it if we defined an additional layer of "freeness" that would be compliant with the FSF's [free distribution guidelines](https://www.gnu.org/distros/free-system-distribution-guidelines.html). However, this would require quite a bit of effort to maintain as it would require packages to be explicitly flagged as free based on their contents and not just their licensing. If this was implemented as an additional optional flag for each package I think it might work, but the overhead in maintaining such a thing would be significant.

I just wanted to put this out there. I think it would be a good thing to do, but I am not sure if the nixpkgs community would be willing to do this as it would require a non-trivial amount of work.
