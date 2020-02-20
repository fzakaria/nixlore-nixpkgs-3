From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mariadb: fix builds on darwin
Date: Thu, 20 Feb 2020 01:45:04 +0000
Message-ID: <70841.c588567018@nixpkgs.nixlore.dev>
In-Reply-To: <70841@nixpkgs.nixlore.dev>
References: <70841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70841#issuecomment-588567018
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

release-19.09 would be the right target channel, I think nixpkgs-19.09-darwin is a "release channel" which reflects what `nix-channel` is looking for.
