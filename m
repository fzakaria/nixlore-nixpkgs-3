From: "sauyon" <sauyon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quodlibet: 4.0.2 -> 4.1.0
Date: Fri, 08 Jun 2018 10:40:36 +0000
Message-ID: <41523.c395722882@nixpkgs.nixlore.dev>
In-Reply-To: <41523@nixpkgs.nixlore.dev>
References: <41523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41523#issuecomment-395722882
X-GitHub-Login: sauyon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've built the new quodlibet-full and am using it with no issues, and can also set locale correctly.

The darwin bug appears to be due to the fact that pyobjc has python3 disabled because builds were erroring (this probably should have been tested, whoops). It's difficult for me to do anything with pyobjc because it's a darwin-only package and so anybody looking to take that over should probably do so.
