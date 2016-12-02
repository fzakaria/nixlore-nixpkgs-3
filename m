From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] common update script (do not merge, PR opened for comments)
Date: Fri, 02 Dec 2016 13:19:40 +0000
Message-ID: <20844.c264452130@nixpkgs.nixlore.dev>
In-Reply-To: <20844@nixpkgs.nixlore.dev>
References: <20844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20844#issuecomment-264452130
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It is easy to update sha256 in-place (it is unique and it has no
> interesting structure inside, after all), and I think source URLs should
> refer to `version`, together with the name. Most of the packages contain
> just one `version = ` line. I remember that having `src.nix` got people
> annoyed last when I tried it, and updating the version in-place seems to
> work just fine in my current experience with auto-updaters.

Can you link to this discussion? I use a `src.nix` or `srcs.nix` for some of my packages. These annoyed people can pry them from my cold, dead hands! :smiley:
