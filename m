From: "pietern" <pietern@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python-wrapper broken by recent re-factoring
Date: Tue, 06 May 2014 00:08:41 +0000
Message-ID: <1826.c42255494@nixpkgs.nixlore.dev>
In-Reply-To: <1826@nixpkgs.nixlore.dev>
References: <1826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1826#issuecomment-42255494
X-GitHub-Login: pietern
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I upgraded to 14.04 and see the same. I use the same approach as @peti; override `extraLibs` for `python27Full` to add extra modules to the wrapper.
