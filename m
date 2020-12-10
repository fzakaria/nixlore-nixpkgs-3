From: "NANASHI0X74" <NANASHI0X74@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Java packages
Date: Thu, 10 Dec 2020 14:14:56 +0000
Message-ID: <20444.c742547062@nixpkgs.nixlore.dev>
In-Reply-To: <20444@nixpkgs.nixlore.dev>
References: <20444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20444#issuecomment-742547062
X-GitHub-Login: NANASHI0X74
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

looks like no one got round to doing all those improvements and fixes in the end, huh? 🙂

I'm currently wondering about wether to build an existing maven based project with nix. I'm fairly new to writing my own derivations and it's been quite a while since I've used java and I've also never really got to know the build systems in the java ecosystem, mostly I relied on my IDE doing the work for me back then.
Some documentation on how to use this to package maven projects would be nice :D
when is fetchmaven needed for example?
I'll just try to naively use mavenbuild on the repository like it's done with maven-hello.
Maybe I can write the documentation myself later if I succeed
