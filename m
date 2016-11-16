From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dockerTools.pullImage does not handle "/"
Date: Wed, 16 Nov 2016 20:12:58 +0000
Message-ID: <20435.c261058175@nixpkgs.nixlore.dev>
In-Reply-To: <20435@nixpkgs.nixlore.dev>
References: <20435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20435#issuecomment-261058175
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uhm didn't think that docker images could have a slash. Yes we should replace / with something like a dash for the nix store path. I believe a bunch of other things would break as well.
