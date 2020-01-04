From: "danielfullmer" <danielfullmer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg: fix cross compilation
Date: Sat, 04 Jan 2020 03:51:23 +0000
Message-ID: <76915.c570753940@nixpkgs.nixlore.dev>
In-Reply-To: <76915@nixpkgs.nixlore.dev>
References: <76915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76915#issuecomment-570753940
X-GitHub-Login: danielfullmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar  Their [configure script](https://github.com/FFmpeg/FFmpeg/blob/master/configure) is a custom bash script. It's not auto-generated as far as I can tell.
