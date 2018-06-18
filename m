From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [wip] multiple-outputs: always build static libraries
Date: Mon, 18 Jun 2018 18:09:41 +0000
Message-ID: <41935.c398145116@nixpkgs.nixlore.dev>
In-Reply-To: <41935@nixpkgs.nixlore.dev>
References: <41935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41935#issuecomment-398145116
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah I am split on whether this is a good idea as well. I like the standardized ".static" output over the usually not standard "enableStatic" vs "useStatic" vs "static", etc. I want to enforce something like this & have it built by Hydra through something like https://github.com/NixOS/nixpkgs/pull/39580 with some Hydra release magic but that has stalled. I am closing this for now though because @vcunat raises some good points on the usefulness of this.
