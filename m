From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dmd: update to 2.066.1
Date: Fri, 14 Nov 2014 13:13:55 +0000
Message-ID: <4976.c63062636@nixpkgs.nixlore.dev>
In-Reply-To: <4976@nixpkgs.nixlore.dev>
References: <4976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4976#issuecomment-63062636
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I fixed 32-bit build of dmd, but there's still the problem that it finds gcc (and perhaps other tools) in its current `$PATH`, which is a problem (can be a bad version due to different number of bits or other reasons).
