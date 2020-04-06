From: "pvgoran" <pvgoran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/gitea: make use of declarative features where applicable
Date: Mon, 06 Apr 2020 03:19:58 +0000
Message-ID: <61923.c609544817@nixpkgs.nixlore.dev>
In-Reply-To: <61923@nixpkgs.nixlore.dev>
References: <61923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61923#issuecomment-609544817
X-GitHub-Login: pvgoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse I know that I can set `createDatabase` to `false`, and my *existing* instance will continue to work as it is. But this is just a hack, not a solution to the problem. NixOS is about reproducibility: I should be able to take the same module configuration, deploy it to another machine, and still get a working instance; if I can't, I'm back to imperative style of configuration.
