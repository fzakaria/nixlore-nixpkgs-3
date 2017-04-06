From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Shoule NIX_ENFORCE_PURITY really silently drop ld arguments?
Date: Thu, 06 Apr 2017 13:12:07 +0000
Message-ID: <24660.c292169714@nixpkgs.nixlore.dev>
In-Reply-To: <24660@nixpkgs.nixlore.dev>
References: <24660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24660#issuecomment-292169714
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I'd like that. Would help us catch and patch more packages that try to do impure things. If we were better about signal-to-noise ratio we could also emit a loud warning, but our builds tend to be so noisy that I doubt anyone would notice 😄
