From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/79] Fixes for various bugs introduced by stdenv update in staging
Date: Fri, 21 Jul 2017 16:05:26 +0000
Message-ID: <27522.c317042036@nixpkgs.nixlore.dev>
In-Reply-To: <27522@nixpkgs.nixlore.dev>
References: <27522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27522#issuecomment-317042036
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What projects routinely build tens of thousands of packages whenever some user opens a PR?

I was referring to the size of the codebase and the number of contributors, the main features that determine the difficulty of coordinating efforts across teams of contributors and subsets of packages. But you're right: the dominant feature here is the resources required by CI. You actually make a good case against contributing to Nixpkgs in the first place: you can't save a drowning man by pouring more water on him.
