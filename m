From: "rizary" <rizary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rustc with musl target
Date: Thu, 03 Dec 2020 03:28:59 +0000
Message-ID: <71195.c737642168@nixpkgs.nixlore.dev>
In-Reply-To: <71195@nixpkgs.nixlore.dev>
References: <71195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71195#issuecomment-737642168
X-GitHub-Login: rizary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@petabyteboy thank you very much!! I've tried with your setup, I get this error:
```
sl --frozen
   Compiling libc v0.2.80
error[E0463]: can't find crate for `std`

error: aborting due to previous error

For more information about this error, try `rustc --explain E0463`.
error: could not compile `libc`

To learn more, run the command again with --verbose.
```

I think I am at `rustPackages_1_48`. The rustc is compiled actually. Now I am still trying with `rustPackages_1_45`. In case I'm missing something, if you want to look into the repo, 

As for nixpkgs-mozilla, I'll try open issue there.
