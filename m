From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Issue installing nix on debian 9 (with solution)
Date: Sat, 11 May 2019 21:01:14 +0000
Message-ID: <61271.c491543533@nixpkgs.nixlore.dev>
In-Reply-To: <61271@nixpkgs.nixlore.dev>
References: <61271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61271#issuecomment-491543533
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think having some info on that would be very helpful. Perhaps the interactive installer could even offer to create that file for you, when it detects that usernamespaces don't work. We probably don't want to make it automatic, because it's possible that some users don't want unpriveleged user namespaces enabled.
