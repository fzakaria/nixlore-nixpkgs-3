From: "jagajaga" <jagajaga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xserver service: add xinitrc window manager
Date: Sat, 28 Nov 2015 18:43:35 +0000
Message-ID: <11273.c160328738@nixpkgs.nixlore.dev>
In-Reply-To: <11273@nixpkgs.nixlore.dev>
References: <11273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11273#issuecomment-160328738
X-GitHub-Login: jagajaga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Didn't you forget to `chmod +x` it?

On 28 November 2015 18:45:15 Bart Brouns notifications@github.com wrote:

> I created an `~/.xsession`, containing
> `
> #!/usr/bin/env bash
> exec urxvtc
> `
> but I'm going to my normal i3 environment.
> 
> Am I doing it wrong? Is this not available in 15.09?
> 
> ---
> 
> Reply to this email directly or view it on GitHub:
> https://github.com/NixOS/nixpkgs/pull/11273#issuecomment-160313244
