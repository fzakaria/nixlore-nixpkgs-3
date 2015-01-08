From: "rbvermaa" <rbvermaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-generate-config should ensure that nix.nrBuildUsers >= autodetected nix.maxJobs
Date: Thu, 08 Jan 2015 10:24:41 +0000
Message-ID: <5637.c69161181@nixpkgs.nixlore.dev>
In-Reply-To: <5637@nixpkgs.nixlore.dev>
References: <5637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5637#issuecomment-69161181
X-GitHub-Login: rbvermaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Or we should add a check on nix.nrBuildUsers to complain that the config is wrong.
