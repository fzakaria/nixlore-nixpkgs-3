From: "dfoxfranke" <dfoxfranke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Darwin fixes for reposurgeon and cvs-fast-export
Date: Sat, 29 Aug 2015 19:51:17 +0000
Message-ID: <9505.c136033839@nixpkgs.nixlore.dev>
In-Reply-To: <9505@nixpkgs.nixlore.dev>
References: <9505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9505#issuecomment-136033839
X-GitHub-Login: dfoxfranke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm closing this pull request and breaking it up into others: #9508, #9526, and #9534. #9508 and #9526 are already merged. After #9534, the only thing that still needs to be fixed before all of `reposurgeon`'s transitive dependencies build on Darwin is #8569, and at this point it looks like that's just a matter of changing `platforms.linux` to `platforms.unix`.
