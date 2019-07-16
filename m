From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] [WIP] Update Azure sdk
Date: Tue, 16 Jul 2019 19:48:55 +0000
Message-ID: <63612.c511959771@nixpkgs.nixlore.dev>
In-Reply-To: <63612@nixpkgs.nixlore.dev>
References: <63612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63612#issuecomment-511959771
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, for the packages that have a high major version than what the `azure` meta package has, I was think of moving those expression under the `python-modules/azure/` directory and then just adding the latest to the python-packages.nix
