From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg: add support for libssh and speex
Date: Wed, 05 Sep 2018 18:44:21 +0000
Message-ID: <46078.c418838395@nixpkgs.nixlore.dev>
In-Reply-To: <46078@nixpkgs.nixlore.dev>
References: <46078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46078#issuecomment-418838395
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`ffmpeg` closure before this change: 128838k, after: 129560k. 
The difference is 585k for `libssh` and 116k for `speex`. Not a big deal IMO.
