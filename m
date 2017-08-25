From: "puffnfresh" <puffnfresh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dockerTools: populate the nix database of the container nix store
Date: Fri, 25 Aug 2017 10:14:05 +0000
Message-ID: <28561.c324878184@nixpkgs.nixlore.dev>
In-Reply-To: <28561@nixpkgs.nixlore.dev>
References: <28561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28561#issuecomment-324878184
X-GitHub-Login: puffnfresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should be optional or outside of dockerTools. We don't use Nix inside of containers and do not want to increase our image sizes with a Nix DB.
