From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [17.09] firefox: fix build
Date: Tue, 20 Mar 2018 17:50:24 +0000
Message-ID: <37457.c374694089@nixpkgs.nixlore.dev>
In-Reply-To: <37457@nixpkgs.nixlore.dev>
References: <37457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37457#issuecomment-374694089
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without it the build failed the same way as in your comment here - https://github.com/NixOS/nixpkgs/pull/37309#issuecomment-374039879, it seems 17.09 backport didn't include that change?
