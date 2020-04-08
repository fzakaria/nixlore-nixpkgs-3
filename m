From: "TheEvilSkeleton" <TheEvilSkeleton@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Too many Lutris packages
Date: Wed, 08 Apr 2020 20:15:33 +0000
Message-ID: <84647.c611170670@nixpkgs.nixlore.dev>
In-Reply-To: <84647@nixpkgs.nixlore.dev>
References: <84647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84647#issuecomment-611170670
X-GitHub-Login: TheEvilSkeleton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'd be interested on fixing 2 though, if it's at all what's going on here. @TheEvilSkeleton, are you aware of this duplication?

No, I just searched for `lutris`, and it showed me three options, which got me confused.

> Is it intentional? If it is, what was your reasoning to have two channels instead of using the nixos one directly?

It wasn't intentional, and I am only using one channel

```
# nix-channel --list                                               
nixos https://nixos.org/channels/nixos-unstable

```

> Remember I don't know how much you know, I'm looking to understand your reasoning to see if this kind of confusion can be avoided without resorting to RTFM in the future. Maybe you knew exactly what you were doing and my questions are bogus after all ¯\(ツ)/¯

I can't tell if I know what I am doing. All I did was try to install Lutris from when using the `nixos-unstable` channel.

> On a related note: could nix search be taught that `pname`, `pname-free` and `pname-wrapped` are the same thing, and somehow conflate the three? If not because they have the same source file, just assuming the naming convention stands. I don't think that last part resembles a good idea, but, as I said, I believe a better job could be done in a supposedly user-friendly tool :/

Sorry, you're asking this to a person that has recently got into NixOS lol. I'm guessing this will be a question you should ask to the maintainers, or to people that know how nix works.
