From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pyyaml: 5.1.2 -> 5.2.0
Date: Sat, 28 Dec 2019 21:50:19 +0000
Message-ID: <76566.r336931671@nixpkgs.nixlore.dev>
In-Reply-To: <76566@nixpkgs.nixlore.dev>
References: <76566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76566#pullrequestreview-336931671
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds on NixOS with reverse dependency failures (~10%).

I have less experience with evaluating python version bumps to core packages. I like the PR, but am not sure how to ensure this does not break too many other packages.
