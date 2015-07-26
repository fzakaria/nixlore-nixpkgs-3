From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam broken with radeon (foss) drivers
Date: Sun, 26 Jul 2015 18:42:37 +0000
Message-ID: <9003.c125026321@nixpkgs.nixlore.dev>
In-Reply-To: <9003@nixpkgs.nixlore.dev>
References: <9003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9003#issuecomment-125026321
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ugh, sounds like yet another version collision between our libraries and Steam Runtime, just like with PulseAudio. I'll see into adding another Ugly Workaround when I can get to this. Also motivates me to finish https://github.com/NixOS/nixpkgs/pull/8299 later, though it can bring more problems than fix for those who try.
