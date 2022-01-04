From: "anilanar" <anilanar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox missing Narrate feature
Date: Tue, 04 Jan 2022 11:48:44 +0000
Message-ID: <78880.c1004742345@nixpkgs.nixlore.dev>
In-Reply-To: <78880@nixpkgs.nixlore.dev>
References: <78880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78880#issuecomment-1004742345
X-GitHub-Login: anilanar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
> spd-say -L
Failed to get voice list.

> spd-say -O
OUTPUT MODULES
espeak-ng
pico
flite

> spd-say -o espeak-ng -L
# Prints a lot of voices

> spd-say -o pico -L
# Prints few voices

> spd-say -o flite -L
# Prints NO voices
```

So I assume firefox must be using an output module that is not available.
