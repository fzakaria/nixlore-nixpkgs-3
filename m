From: "douineauromain" <douineauromain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: youtube-dl missing ffprobe and/or avprobe
Date: Mon, 23 May 2016 13:05:55 +0000
Message-ID: <5236.c220974541@nixpkgs.nixlore.dev>
In-Reply-To: <5236@nixpkgs.nixlore.dev>
References: <5236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5236#issuecomment-220974541
X-GitHub-Login: douineauromain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@chaitanya11 

Hi, I've
`E: Package 'ffmpeg' has no installation candidate`
on Ubuntu 14.04 64bits.

It's strange I have youtube-dl installed, but `youtube-dl --extract-audio --audio-format mp3` with youtube create me a big mp3 file which contains also video data.

`sudo apt-get install -y libav-tools` worked but still same problem.

Thanks
