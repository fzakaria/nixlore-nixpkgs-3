From: "aswan89" <aswan89@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Hangups 0.4.5
Date: Fri, 31 Aug 2018 13:20:57 +0000
Message-ID: <44425.c417661852@nixpkgs.nixlore.dev>
In-Reply-To: <44425@nixpkgs.nixlore.dev>
References: <44425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44425#issuecomment-417661852
X-GitHub-Login: aswan89
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I waffled on whether to include it as a package vs. as an application. My reading of the Nix python documentation made it sound like the primary reason for building as a package vs. an application was so it would build for both python 2 and python 3. Hangups isn't compatible with python 3 at all so I figured it would be easier to build it as an application vs. trying to disable it for python 2.
