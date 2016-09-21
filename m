From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Use machinectl shell for nixos-container run/root-login instead of nsenter+su
Date: Wed, 21 Sep 2016 22:07:05 +0000
Message-ID: <18825.c248757207@nixpkgs.nixlore.dev>
In-Reply-To: <18825@nixpkgs.nixlore.dev>
References: <18825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18825#issuecomment-248757207
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have changes to `nixos-container` lying around for a few months.. Here's the branch 
https://github.com/groxxda/nixpkgs/commits/nixos-container

Concerning the `run` change, I was using `systemd-run` for that.
It will require an absolute path, so this is breaking at the moment. But imho it is the right way to go.
