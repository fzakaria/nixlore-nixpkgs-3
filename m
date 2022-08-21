From: "JunaidMQ" <JunaidMQ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: octave cannot read image (imread)
Date: Sun, 21 Aug 2022 09:04:18 +0000
Message-ID: <54929.c1221503414@nixpkgs.nixlore.dev>
In-Reply-To: <54929@nixpkgs.nixlore.dev>
References: <54929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54929#issuecomment-1221503414
X-GitHub-Login: JunaidMQ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > So @pca006132 did you test overriding `graphicsmagick` for `octave`?
> 
> ```nix
>     (octaveFull.override {
>       graphicsmagick = (graphicsmagick.override {
>         quantumdepth = 32;
>       });
>     })
> ```
> 
> I did this in my package list and fixed the problem.

I am having the same issue, I used conda to install the octave on MacOS, octave version is 6.2.0.May I know In which directory should I create the file to override graphicsmagick` for `octave`. if you could elaborate on the steps, that would be helpful. Thanks. Really appreciate your help.
