From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] init hostsblock (and kwakd)
Date: Sat, 18 Mar 2017 18:15:38 +0000
Message-ID: <23686.c287564273@nixpkgs.nixlore.dev>
In-Reply-To: <23686@nixpkgs.nixlore.dev>
References: <23686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23686#issuecomment-287564273
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you configure the target file, I wonder? Because if the target file can be changed, one could use it on NixOS by reading the output file inside `configuration.nix` using `builtins.readFile`
