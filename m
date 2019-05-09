From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ffmpeg-full: nvenc doesn't imply nonfree licensing
Date: Thu, 09 May 2019 18:04:31 +0000
Message-ID: <55442.c491006749@nixpkgs.nixlore.dev>
In-Reply-To: <55442@nixpkgs.nixlore.dev>
References: <55442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55442#issuecomment-491006749
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From the official [LICENSE notice](https://git.ffmpeg.org/gitweb/ffmpeg.git/blob/HEAD:/LICENSE.md#l116) from ffmpeg git tree :
> The NVENC library, while its header file is licensed under the compatible MIT license, requires a proprietary binary blob at run time, and is deemed to be incompatible with the GPL. We are not certain if it is compatible with the LGPL, but we require `--enable-nonfree` even with LGPL configurations in case it is not.
