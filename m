From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fontconfig warning when starting konsole
Date: Mon, 10 Apr 2017 14:49:31 +0000
Message-ID: <24596.c292972822@nixpkgs.nixlore.dev>
In-Reply-To: <24596@nixpkgs.nixlore.dev>
References: <24596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24596#issuecomment-292972822
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, that's the variable causing it.  It forces fontconfig to use pre-2.11 config.
