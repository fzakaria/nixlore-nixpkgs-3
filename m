From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] indicator-application-gtk3: 12.10.0 -> 12.10.1
Date: Wed, 15 Aug 2018 22:52:54 +0000
Message-ID: <45052.c413364274@nixpkgs.nixlore.dev>
In-Reply-To: <45052@nixpkgs.nixlore.dev>
References: <45052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45052#issuecomment-413364274
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's because it wanted to install there using the libindicators `indicatordir`.
It shouldn't be a problem and I've done it virtually as before 

 * https://github.com/NixOS/nixpkgs/pull/45052/files#diff-755e3688d8e01d3e67fb763c8315c8aeL36
* https://github.com/NixOS/nixpkgs/pull/45052/files#diff-755e3688d8e01d3e67fb763c8315c8aeR42
