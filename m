From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] spotifyd: 0.2.11 -> 0.2.14
Date: Sat, 21 Sep 2019 21:20:57 +0000
Message-ID: <69193.c533831110@nixpkgs.nixlore.dev>
In-Reply-To: <69193@nixpkgs.nixlore.dev>
References: <69193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69193#issuecomment-533831110
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@anderslundstedt thanks for reviewing
>Perhaps split this into two commits? 

sure, I've split it in two commits
> I guess ALSA is not available for Darwin so perhaps it would make sense to create a wrapper on Darwin 

I'm not sure about this, I would prefer this to handled upstream. I think https://github.com/Spotifyd/spotifyd/issues/297 is related.
