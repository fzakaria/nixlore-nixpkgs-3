From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dockerTools: populate the nix database of the container nix store
Date: Fri, 25 Aug 2017 16:41:08 +0000
Message-ID: <28561.c324973796@nixpkgs.nixlore.dev>
In-Reply-To: <28561@nixpkgs.nixlore.dev>
References: <28561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28561#issuecomment-324973796
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@puffnfresh I added the option `populateNixDb` to `dockerTools.buildImage` and set it to false by default.
