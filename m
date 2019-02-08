From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "git-gui" is not inside gitAndTools.gitFull package
Date: Fri, 08 Feb 2019 17:16:32 +0000
Message-ID: <55071.c461877147@nixpkgs.nixlore.dev>
In-Reply-To: <55071@nixpkgs.nixlore.dev>
References: <55071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55071#issuecomment-461877147
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, that's pretty strange, I'm guessing `ls $(nix path-info nixpkgs.gitFull)/libexec/git-core/git-gui` is also successful. Not sure what's up then (I'm on NixOS so the difference could be due to that, but seems weird).
