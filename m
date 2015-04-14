From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Configure NixOS from EC2 user-data
Date: Tue, 14 Apr 2015 13:16:42 +0000
Message-ID: <7370.c92821540@nixpkgs.nixlore.dev>
In-Reply-To: <7370@nixpkgs.nixlore.dev>
References: <7370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7370#issuecomment-92821540
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra I think that makes sense, thanks! Will update the PR in the next couple of days and report back if I run into any issues :smile: 

Did my reasoning for using a separate `amazon-init.nix` make sense? I don't feel nearly as strongly about that, so if you think it makes more sense to go straight to `configuration.nix` I'm happy to shove it in there.
