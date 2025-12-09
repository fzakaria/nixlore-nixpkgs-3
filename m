From: "hawkrives" <hawkrives@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: awscli reads in the environment's PYTHONPATH (it should ignore it to avoid issues when you have PYTHONPATH set inside a nix-shell)
Date: Tue, 09 Dec 2025 09:09:36 +0000
Message-ID: <47900.c3631142122@nixpkgs.nixlore.dev>
In-Reply-To: <47900@nixpkgs.nixlore.dev>
References: <47900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47900#issuecomment-3631142122
X-GitHub-Login: hawkrives
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Resolved by https://github.com/NixOS/nixpkgs/pull/428297, I think?
