From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnugrep: fix cross-compilation (buildInputs -> nativeBuildInputs)
Date: Sat, 20 Jun 2015 17:56:54 +0000
Message-ID: <8433.c113795184@nixpkgs.nixlore.dev>
In-Reply-To: <8433@nixpkgs.nixlore.dev>
References: <8433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8433#issuecomment-113795184
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wait this pr doesn't make sense, pcre is something grep links against so it
should be a build input not native build input.

On Sat, Jun 20, 2015, 10:54 William Kennington william@wkennington.com
wrote:

> I think this has to do with the grep update maybe? I've built them not
> that long ago but was running into this issue today and thought it was due
> to some other changes I made.
> 
> On Sat, Jun 20, 2015, 06:50 Bjørn Forsman notifications@github.com
> wrote:
> 
> > Still, the bootstrap tools would have to had to be built at _some_ point
> > :-)
> > 
> > —
> > Reply to this email directly or view it on GitHub
> > https://github.com/NixOS/nixpkgs/pull/8433#issuecomment-113770223.
