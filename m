From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: add openssh as a runtime dependency
Date: Thu, 31 Mar 2016 18:45:05 +0000
Message-ID: <14207.c204072479@nixpkgs.nixlore.dev>
In-Reply-To: <14207@nixpkgs.nixlore.dev>
References: <14207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14207#issuecomment-204072479
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  We like to avoid knobs as it causes exponential blowup.

Speak for yourself, please. I, for one, totally love knobs and add them whereever I feel like it. I don't buy into a one-size-fits-all approach and I like Nix precisely because it _does_ tackle the complexity involved in giving me a way to choose.

> I'm still not seeing a very compelling case for making this thing special and implicit.

`git` is by no means a special case. We find optional dependencies through `$PATH` all over the place. That technique is common practice in Nixpkgs and in every other distribution I know of. So I don't think it's appropriate to colour that practice like some "special exception". It's not.
