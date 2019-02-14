From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enable debug symbols for all packages
Date: Thu, 14 Feb 2019 16:50:25 +0000
Message-ID: <18530.c463701973@nixpkgs.nixlore.dev>
In-Reply-To: <18530@nixpkgs.nixlore.dev>
References: <18530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18530#issuecomment-463701973
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I mean to try to enable all debug symbols globally. I don't really care about specifics, but the ```mkdir -p $debug``` hack seemed like the easiest way to avoid tons of ```separateDebugInfo = false``` for everything in the tree.
