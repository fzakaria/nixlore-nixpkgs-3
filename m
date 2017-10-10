From: "therealpxc" <therealpxc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish: always set up the basic Nix env during shell initialization
Date: Tue, 10 Oct 2017 18:31:29 +0000
Message-ID: <30284.c335566207@nixpkgs.nixlore.dev>
In-Reply-To: <30284@nixpkgs.nixlore.dev>
References: <30284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30284#issuecomment-335566207
X-GitHub-Login: therealpxc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@yurrriq with current nix-darwin, this won't quite work. It will work with NixOS only because the Nixpkgs and NixOS modules are in the same repo, so I can directly include concomitant changes. I can let you know what changes from @cbarrett's PR are needed if you're interested (it's a one-liner). Otherwise, if you could test this with vanilla Nix that would also be helpful.
