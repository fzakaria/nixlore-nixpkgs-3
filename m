From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.influxdb service requires java ?
Date: Tue, 09 Apr 2019 23:15:56 +0000
Message-ID: <59124.c481474416@nixpkgs.nixlore.dev>
In-Reply-To: <59124@nixpkgs.nixlore.dev>
References: <59124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59124#issuecomment-481474416
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fyi: Nix 2.0 has a high level `nix why-depends` command that should in theory serve this usecase
