From: "puzzlewolf" <puzzlewolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gazebo: remove
Date: Wed, 27 May 2020 09:07:26 +0000
Message-ID: <88466.c634531244@nixpkgs.nixlore.dev>
In-Reply-To: <88466@nixpkgs.nixlore.dev>
References: <88466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88466#issuecomment-634531244
X-GitHub-Login: puzzlewolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you all for your answers!

@therealpxc: Ok, I'll remove `pxc` from `maintainer-list.nix`, and from the packages where you are listed as maintainer. 
I noticed that `ignition.transport` is broken since 2018, so I'll remove that package too.
Do you think it makes sense to keep `genromfs`, `ignition-math` and `qgroundcontrol` around?
