From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python: get rid of `--prefix PYTHONPATH`
Date: Sat, 13 Jan 2018 00:09:02 +0000
Message-ID: <22688.c357389053@nixpkgs.nixlore.dev>
In-Reply-To: <22688@nixpkgs.nixlore.dev>
References: <22688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22688#issuecomment-357389053
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added `--prefix PYTHONPATH` to mpv a while back to load vapoursynth.
I don't think `python.withPackages` can be used here because it's not a python package.
What's the difference between `--set` and `--prefix`?
