From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools.buildImage: do not add /nix/store in the tar stream
Date: Thu, 15 Feb 2018 12:56:46 +0000
Message-ID: <34939.c365919479@nixpkgs.nixlore.dev>
In-Reply-To: <34939@nixpkgs.nixlore.dev>
References: <34939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34939#issuecomment-365919479
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, why not. I’m not sure how backports work tbh, I think the easiest is if you recreate the PR against the stable branch.
