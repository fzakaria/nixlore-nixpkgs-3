From: "wagnerf42" <wagnerf42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Legacy nvidia driver 340 fails to compile with recent linux kernel 5.4
Date: Tue, 05 May 2020 16:08:27 +0000
Message-ID: <83492.c624147675@nixpkgs.nixlore.dev>
In-Reply-To: <83492@nixpkgs.nixlore.dev>
References: <83492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83492#issuecomment-624147675
X-GitHub-Login: wagnerf42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm that if I do :
LD_PRELOAD=/run/opengl-driver/lib/libGL.so.340.108 glxinfo

opengl starts working
