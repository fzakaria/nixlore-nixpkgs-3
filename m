From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [18.09] flatpak: 1.0.2 -> 1.0.4 (cherry-picked from master)
Date: Fri, 26 Oct 2018 16:27:07 +0000
Message-ID: <49117.c433465952@nixpkgs.nixlore.dev>
In-Reply-To: <49117@nixpkgs.nixlore.dev>
References: <49117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49117#issuecomment-433465952
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well after looking it up 1.0.3 has:

> permissions: Avoid errors if there is no permissions table

And 1.0.4 has:

> A crash was fixed when reading invalid .flatpakref files.
> A crash during updates when a local ref was unexpectedly missing was fixed.
> An error case on uninstalling was incorrectly returning success even
> thought there was an error.

So it seems reasonable to backport
