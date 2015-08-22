From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xlockmore: clean configure flags and add Xinerama and DPMS support
Date: Sat, 22 Aug 2015 06:22:50 +0000
Message-ID: <9391.c133644092@nixpkgs.nixlore.dev>
In-Reply-To: <9391@nixpkgs.nixlore.dev>
References: <9391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9391#issuecomment-133644092
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't find good that `inputs` remains in runtime closure. However, it's only in RPATH, so that should be easily fixable...
