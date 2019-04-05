From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nauty: disable cpu feature detection
Date: Fri, 05 Apr 2019 19:26:57 +0000
Message-ID: <58961.c480394853@nixpkgs.nixlore.dev>
In-Reply-To: <58961@nixpkgs.nixlore.dev>
References: <58961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58961#issuecomment-480394853
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should probably specify somewhere what the minimum required CPU instruction set for Nixpkgs is. Not being able to use instructions like popcnt is pretty bad for performance.
