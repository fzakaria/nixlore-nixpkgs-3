From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qtractor: 0.9.8 -> 0.9.9
Date: Wed, 07 Aug 2019 17:16:19 +0000
Message-ID: <66132.r272109258@nixpkgs.nixlore.dev>
In-Reply-To: <66132@nixpkgs.nixlore.dev>
References: <66132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66132#pullrequestreview-272109258
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`nix-review` passes on NixOS
diff LGTM
binary works

NOTE: I do get a `10:14:11.156 The audio/MIDI engine could not be started. Make sure the JACK audio server (jackd) and/or the ALSA Sequencer kernel module (snd-seq-midi) are up and running and then restart the session.`
but I think that has more to do with my system than the package.

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
