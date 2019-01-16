From: "chekoopa" <chekoopa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't run Xorg on Intel-Nvidia laptop
Date: Wed, 16 Jan 2019 05:29:31 +0000
Message-ID: <53269.c454657098@nixpkgs.nixlore.dev>
In-Reply-To: <53269@nixpkgs.nixlore.dev>
References: <53269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53269#issuecomment-454657098
X-GitHub-Login: chekoopa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe you could try unstable and/or latest kernel? It helped in my case (my AMD laptop failed to start X as well on 18.09, runs fine on unstable).

`4.14.79` kernel seems to be latest for stable 18.03 channel. But 18.09 also does not work.

Well, I can try switching to unstable, though first I'll need to perform some cleanup (rebuild definitely will require much space). Though, will keep this generation to reproduce any suggestions here.

...oh wait, we have 18.09 stable live ISO to do that, eh.

UPD: [my kernel modules](https://gist.github.com/chekoopa/a2815304db6d3b7cd3f24553393a2b99) for those, who is interested
