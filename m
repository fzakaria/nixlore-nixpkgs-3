From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: krunner-pass build failure
Date: Fri, 12 Apr 2019 19:27:45 +0000
Message-ID: <59355.c482694864@nixpkgs.nixlore.dev>
In-Reply-To: <59355@nixpkgs.nixlore.dev>
References: <59355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59355#issuecomment-482694864
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream issue here looks like the same problem
* https://github.com/akermu/krunner-pass/issues/12

Needs a patch in the `CMakeLists.txt` probably.
