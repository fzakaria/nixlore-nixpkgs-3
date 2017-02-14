From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openblas: disable static libs
Date: Tue, 14 Feb 2017 22:30:16 +0000
Message-ID: <22726.c279857302@nixpkgs.nixlore.dev>
In-Reply-To: <22726@nixpkgs.nixlore.dev>
References: <22726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22726#issuecomment-279857302
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would a config option be better? We shouldn't have to build statically unless we actually need it.
