From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trivial-builders.nix: add writeShellScriptBin builder
Date: Wed, 05 Oct 2016 08:46:24 +0000
Message-ID: <19050.c251617308@nixpkgs.nixlore.dev>
In-Reply-To: <19050@nixpkgs.nixlore.dev>
References: <19050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19050#issuecomment-251617308
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at nixpkgs there are more instances where `writeShellScript` could be used instead of the specialized form, which installs scripts to bin.
