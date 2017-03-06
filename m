From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gplates: use boost 160
Date: Mon, 06 Mar 2017 17:29:07 +0000
Message-ID: <23489.c284469117@nixpkgs.nixlore.dev>
In-Reply-To: <23489@nixpkgs.nixlore.dev>
References: <23489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23489#issuecomment-284469117
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get:

````
error: while evaluating ‘callPackageWith’ at /home/tmtynkky/.nox/nixpkgs/lib/customisation.nix:95:35, called from /home/tmtynkky/.nox/nixpkgs/pkgs/top-level/all-packages.nix:17469:13:
while evaluating ‘makeOverridable’ at /home/tmtynkky/.nox/nixpkgs/lib/customisation.nix:54:24, called from /home/tmtynkky/.nox/nixpkgs/lib/customisation.nix:99:8:
anonymous function at /home/tmtynkky/.nox/nixpkgs/pkgs/applications/science/misc/gplates/default.nix:1:1 called with unexpected argument ‘boost’, at /home/tmtynkky/.nox/nixpkgs/lib/customisation.nix:56:12
````
