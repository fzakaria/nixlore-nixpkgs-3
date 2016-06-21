From: "ericbmerritt" <ericbmerritt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elixir: 1.2.6 -> 1.3.0
Date: Tue, 21 Jun 2016 16:00:21 +0000
Message-ID: <16400.c227486915@nixpkgs.nixlore.dev>
In-Reply-To: <16400@nixpkgs.nixlore.dev>
References: <16400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16400#issuecomment-227486915
X-GitHub-Login: ericbmerritt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I strongly suspect that hexPackages needs to be regenerated as part of this change. If history is any indicator, a lot of the Elixir packages will break and need to be removed from the list of available packages.
