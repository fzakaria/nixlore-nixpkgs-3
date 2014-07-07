From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chromium plugins are broken
Date: Mon, 07 Jul 2014 14:06:00 +0000
Message-ID: <2799.c48182160@nixpkgs.nixlore.dev>
In-Reply-To: <2799@nixpkgs.nixlore.dev>
References: <2799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2799#issuecomment-48182160
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW, the hangouts plugin doesn't work, is that related? I have
chromium.enableGoogleTalkPlugin = true; in my nixpkgs/config.nix

On Mon, Jul 7, 2014 at 11:48 AM, aszlig notifications@github.com wrote:

> We could turn chromium_Wrapper into an alias of chromium_ and turn on all
> the plugins that are available as PPAPI plugins and if the user has choosen
> to enable a plugin that's NSAPI-only we could display some error/warning.
> 
> The question is: Should it be just a warning or an error?
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/2799#issuecomment-48159374.
