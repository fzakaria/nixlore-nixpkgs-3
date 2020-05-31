From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 84: ffmpeg-4.2.2: 1 advisory
Date: Sun, 31 May 2020 07:37:45 +0000
Message-ID: <88284.c636435039@nixpkgs.nixlore.dev>
In-Reply-To: <88284@nixpkgs.nixlore.dev>
References: <88284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88284#issuecomment-636435039
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[The fix](https://github.com/FFmpeg/FFmpeg/commit/838105153a5) was included in 4.2.3, pushed to our [master](https://github.com/NixOS/nixpkgs/pull/88561) and [20.03](https://github.com/NixOS/nixpkgs/pull/89149).  I don't consider 19.09 supported anymore, but let me pick it in 7071e7670 and 76248ee3d.
