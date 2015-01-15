From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchgit is non-deterministic when given leaveDotGit = true and fetchSubmodules = false
Date: Thu, 15 Jan 2015 02:18:39 +0000
Message-ID: <5777.c70030005@nixpkgs.nixlore.dev>
In-Reply-To: <5777@nixpkgs.nixlore.dev>
References: <5777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5777#issuecomment-70030005
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like those `nix-prefetch-*` scripts in general should almost completely clear out your environment
