From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] module gitlab-runner: introduce configOptions and configFile
Date: Tue, 22 Aug 2017 19:20:27 +0000
Message-ID: <28293.c324125715@nixpkgs.nixlore.dev>
In-Reply-To: <28293@nixpkgs.nixlore.dev>
References: <28293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28293#issuecomment-324125715
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bachp i disapprove of this, just keeping badly written options for compatibility sake is not a good way forward. Adding mkRenamedOptionModule is a good way, marking the option as deprecated would be even better, not sure if there is currently a way to do this in nixpkgs.

If someone really wants to write the configuration by hand, the function `pkgs.writeText` can be used.
