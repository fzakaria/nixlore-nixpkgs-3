From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No documentation for `placeholder` requiring nix v2
Date: Tue, 27 Mar 2018 15:50:02 +0000
Message-ID: <37875.c376575753@nixpkgs.nixlore.dev>
In-Reply-To: <37875@nixpkgs.nixlore.dev>
References: <37875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37875#issuecomment-376575753
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess this is the reason we call it unstable😄. Hopefully the 17.09 channel still works.

It looks like @jtojnar has a PR to revert this which will hopefully be merged soon. In the meantime I suggest switching to the nixos-17.09 (or nixpkgs-17.09-darwin on macOS).
