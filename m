From: "mogorman" <mogorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Problems with desktop environments copying .desktop files
Date: Fri, 08 Jan 2016 16:53:38 +0000
Message-ID: <11471.c170053789@nixpkgs.nixlore.dev>
In-Reply-To: <11471@nixpkgs.nixlore.dev>
References: <11471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11471#issuecomment-170053789
X-GitHub-Login: mogorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think this is fixable unless we changed .desktop files to link to current-system instead of their full nix paths
