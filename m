From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aspino: fix build
Date: Thu, 15 Mar 2018 04:06:01 +0000
Message-ID: <36933.c373254344@nixpkgs.nixlore.dev>
In-Reply-To: <36933@nixpkgs.nixlore.dev>
References: <36933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36933#issuecomment-373254344
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Typically the way people solve this is they add back in the old package as something like `glucose_4_0` at the top level, then you can do `{glucose = glucose_4_0;}` in the callPackage for aspino.
