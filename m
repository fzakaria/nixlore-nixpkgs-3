From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Remove pkgs aliases
Date: Fri, 08 Apr 2016 11:08:07 +0000
Message-ID: <14398.c207380211@nixpkgs.nixlore.dev>
In-Reply-To: <14398@nixpkgs.nixlore.dev>
References: <14398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14398#issuecomment-207380211
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Those changes seem both trivial (and shouldn't change hashes if I understand correctly) and affecting fast-moving target (`all-packages.nix`). I suppose we should merge this ASAP and push further changes like this directly to master to ease burden on @nbp and others who need to keep the branch mergeable -- what do you think?
