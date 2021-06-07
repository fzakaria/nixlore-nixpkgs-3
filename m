From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rename virtualisation.* namespace into virtualization.*
Date: Mon, 07 Jun 2021 11:31:28 +0000
Message-ID: <10723.c855848362@nixpkgs.nixlore.dev>
In-Reply-To: <10723@nixpkgs.nixlore.dev>
References: <10723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10723#issuecomment-855848362
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why isn't aliasing and supporting both mentioned? If Erlang can use `Behavior` and  `Behaviour`, and it doesn't seem to matter, why can't Nix?

I run into this whenever I run

```console
# nix optimise store
```

I even out of habit had to backspace my _zee_ (ha) to type that example. 

I'm biased as an American English speaker, although I don't know what would be wrong with just allowing both `-ize` and `-ise` and `-or`, `-our` if it makes people feel more "at home" using Nix. Seeing British ex-coworkers struggle during pair programming with CSS because of `color` vs. `colour` is just needlessly frustrating when both keys could be supported.
