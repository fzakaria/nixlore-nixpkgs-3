From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Replace `command-not-found' with nix-index
Date: Tue, 01 May 2018 19:28:35 +0000
Message-ID: <39789.c385765029@nixpkgs.nixlore.dev>
In-Reply-To: <39789@nixpkgs.nixlore.dev>
References: <39789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39789#issuecomment-385765029
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Deprecating command-not-found.pl *after* it has been established that nix-index is better for the existing use case is :+1: for me. 

First add a default off NixOS module which uses nix-index instead of command-not-found.pl, collect some data about usage (for example, your own), and then use that to build the case for actually making that optional module the default.
