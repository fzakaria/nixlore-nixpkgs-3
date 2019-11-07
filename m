From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graalvm: Use lib.getVersion for stdenv.cc
Date: Thu, 07 Nov 2019 23:17:03 +0000
Message-ID: <71472.c551310437@nixpkgs.nixlore.dev>
In-Reply-To: <71472@nixpkgs.nixlore.dev>
References: <71472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71472#issuecomment-551310437
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

lib.getVersion should be preferred over  `.version` regardless
