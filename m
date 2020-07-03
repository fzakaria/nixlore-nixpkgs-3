From: "neirenoir" <neirenoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gimp: bad interpreter
Date: Fri, 03 Jul 2020 02:06:32 +0000
Message-ID: <60937.c653295088@nixpkgs.nixlore.dev>
In-Reply-To: <60937@nixpkgs.nixlore.dev>
References: <60937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60937#issuecomment-653295088
X-GitHub-Login: neirenoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have found this issue can be fixed by installing the python package by yourself (which is weird: it looks like GIMP may be trying to use the `python2` command from your `$PATH`). I have it in my systemPackages and I got past that stage. However, #87883 is still blocking the usage of some plugins.
