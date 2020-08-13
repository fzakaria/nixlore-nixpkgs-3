From: "garrett-hopper" <garrett-hopper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Emacs doesn't follow Xresources settings on nixos-unstable
Date: Thu, 13 Aug 2020 20:45:47 +0000
Message-ID: <28221.c673701745@nixpkgs.nixlore.dev>
In-Reply-To: <28221@nixpkgs.nixlore.dev>
References: <28221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28221#issuecomment-673701745
X-GitHub-Login: garrett-hopper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like changing from `emacs.$property` to `*.$property` makes it work, so it does appear to be something to do with the name changing.
