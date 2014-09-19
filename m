From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: packageOverrides not being called from nixos-rebuild
Date: Fri, 19 Sep 2014 23:59:50 +0000
Message-ID: <4132.c56249967@nixpkgs.nixlore.dev>
In-Reply-To: <4132@nixpkgs.nixlore.dev>
References: <4132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4132#issuecomment-56249967
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I actually had a problem like OP some time ago; when I've tried to override wrapFirefox and firefoxWrapper, it just wasn't called at all (`abort` and things like that were ignored).
