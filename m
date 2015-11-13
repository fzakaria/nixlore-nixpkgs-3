From: "fenix011" <fenix011@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: youtube-dl missing ffprobe and/or avprobe
Date: Fri, 13 Nov 2015 18:19:11 +0000
Message-ID: <5236.c156507572@nixpkgs.nixlore.dev>
In-Reply-To: <5236@nixpkgs.nixlore.dev>
References: <5236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5236#issuecomment-156507572
X-GitHub-Login: fenix011
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i solved it in my Debian GNU/Linux like suggested by @phihag [here](https://github.com/rg3/youtube-dl/issues/3160)

`sudo apt-get install -y libav-tools`
