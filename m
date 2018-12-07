From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages: Regenerate
Date: Fri, 07 Dec 2018 16:37:31 +0000
Message-ID: <51613.c445289620@nixpkgs.nixlore.dev>
In-Reply-To: <51613@nixpkgs.nixlore.dev>
References: <51613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51613#issuecomment-445289620
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ma27 See: https://github.com/NixOS/nixpkgs/pull/36528 for azure-cli. I don't think we will able to get notified about security issues in our npm package set. That's why I would not include packages that are no longer upstream maintained.
