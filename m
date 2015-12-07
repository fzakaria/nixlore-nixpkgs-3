From: "mcmtroffaes" <mcmtroffaes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] partclone: fix sha256 and buildInputs
Date: Mon, 07 Dec 2015 15:35:26 +0000
Message-ID: <11526.c162559882@nixpkgs.nixlore.dev>
In-Reply-To: <11526@nixpkgs.nixlore.dev>
References: <11526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11526#issuecomment-162559882
X-GitHub-Login: mcmtroffaes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, horrific, I know. But that's really the actual tag name, see https://github.com/Thomas-Tsai/partclone/tree/stable and also the output of `git tag` below. Shall I change it to the commit id, or add a note that this is really the tag name?

```
$ git clone git@github.com:Thomas-Tsai/partclone.git
$ cd partclone
$ git tag
0.2.26-stable
0.2.3
0.2.47
0.2.48-stable
0.2.54
0.2.55
0.2.56
0.2.58
0.2.60
0.2.61
0.2.62
0.2.65
0.2.67
0.2.68
0.2.69
0.2.70
0.2.71
0.2.72
0.2.73
0.2.74
0.2.75
0.2.76
0.2.78
0.2.79
0.2.8
0.2.80
0.2.81
0.2.82
0.2.83
0.2.84
0.2.85
0.2.86
debian/0.2.33
debian/0.2.34
debian/0.2.35
debian/0.2.36
debian/0.2.37
debian/0.2.38
debian/0.2.39
debian/0.2.40
debian/0.2.41
debian/0.2.42
debian/0.2.43
debian/0.2.44
debian/0.2.45
debian/0.2.46
debian/0.2.47
debian/0.2.48
stable
```
