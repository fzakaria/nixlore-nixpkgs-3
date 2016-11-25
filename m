From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] portaudio: 19-20140130 -> 19-20161030
Date: Fri, 25 Nov 2016 07:05:12 +0000
Message-ID: <20592.c262893066@nixpkgs.nixlore.dev>
In-Reply-To: <20592@nixpkgs.nixlore.dev>
References: <20592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20592#issuecomment-262893066
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For prefetching sources I recommend
```
$ nix-prefetch-url -A portaudio.src
downloading ‘http://www.portaudio.com/archives/pa_stable_v190600_20161030.tgz’... [831/1417 KiB, 708.3 KiB/s]
path is ‘/nix/store/6lvv07wxgwi6641jkqbb11s20qdk3b7f-pa_stable_v190600_20161030.tgz’
04qmin6nj144b8qb9kkd9a52xfvm0qdgm8bg8jbl7s3frmyiv8pm
```
