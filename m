From: "jgeerds" <jgeerds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add virtualenvwrapper and its dependencies
Date: Tue, 22 Jul 2014 21:45:08 +0000
Message-ID: <3314.c49805658@nixpkgs.nixlore.dev>
In-Reply-To: <3314@nixpkgs.nixlore.dev>
References: <3314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3314#issuecomment-49805658
X-GitHub-Login: jgeerds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You are right. It works perfect inside  `nix-shell -p [...]`. I guess I have to learn the nix concept ;-) It would be nice if the virtualenvwrapper were globally available (and not only inside the specific nix-shell). I think the best way to do this is to define a python27Full with some extraLibs, right?

However, I just updated the recipe to patch the `which` command.

I think this pull request is now ready to merge
