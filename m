From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ffmpeg(and -full) updates, use SDL2 instead of SDL for versions >3.2
Date: Sun, 23 Apr 2017 20:57:46 +0000
Message-ID: <25132.c296488145@nixpkgs.nixlore.dev>
In-Reply-To: <25132@nixpkgs.nixlore.dev>
References: <25132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25132#issuecomment-296488145
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The announcement mentions nothing about backwards compatibility. I see a couple of fields [removed](https://abi-laboratory.pro/tracker/compat_report/ffmpeg/3.2.4/3.3/c9c8e/abi_compat_report.html#Type_Problems_High) from `struct AVFilterLink`. I suspect this won't cause a major problem and we can attempt to just update it like this.
