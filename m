From: "gleber" <gleber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] [WIP] Add erlang modules based on Hex.pm and rebar3
Date: Thu, 10 Dec 2015 23:07:28 +0000
Message-ID: <11614.c163781730@nixpkgs.nixlore.dev>
In-Reply-To: <11614@nixpkgs.nixlore.dev>
References: <11614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11614#issuecomment-163781730
X-GitHub-Login: gleber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've put registry file into repo for now, but as @obadz pointed out, this won't fly since the file is too big. I will replace it later with external git repo which would store snapshots of this file and be automatically managed by the tooling which will create .nix files for erlang packages.
