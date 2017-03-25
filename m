From: "therealpxc" <therealpxc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: $PATH is incorrect when running fish in a nix-shell
Date: Sat, 25 Mar 2017 03:48:51 +0000
Message-ID: <18946.c289186398@nixpkgs.nixlore.dev>
In-Reply-To: <18946@nixpkgs.nixlore.dev>
References: <18946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18946#issuecomment-289186398
X-GitHub-Login: therealpxc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That didn't seem to help. I am now able to log in (looks like the omf plugin 'local-config' was causing the hang. Lots of things are getting errors. I checked my path and it's set to /bin and /usr/bin.

I think maybe the user config is being read before the PATH is set.
