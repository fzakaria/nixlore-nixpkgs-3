From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makewrapper: use case statement, fail on bad args
Date: Thu, 29 Sep 2016 14:01:29 +0000
Message-ID: <19061.c250474479@nixpkgs.nixlore.dev>
In-Reply-To: <19061@nixpkgs.nixlore.dev>
References: <19061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19061#issuecomment-250474479
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, unfortunately we can't control what goes into /bin/sh on darwin, so shebangs that refer to that aren't managed by Nix. Yet another reason that it would be nice if we aimed to kill that as well as /usr/bin/env. NixOS isn't the only Nix user 😦
