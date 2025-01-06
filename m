From: "elikoga" <elikoga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.GitPython: set path to git executable
Date: Mon, 06 Jan 2025 14:50:51 +0000
Message-ID: <41844.c2573271377@nixpkgs.nixlore.dev>
In-Reply-To: <41844@nixpkgs.nixlore.dev>
References: <41844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41844#issuecomment-2573271377
X-GitHub-Login: elikoga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In that case it seems to me like this is patched to allow for better packaging of nixpkgs downstream dependants of gitpython.

For `poetry2nix` for example. I expected this patch not to be there, since I am doing the "providing-git-binary" myself at the end of the package application step. Or am I understanding this wrong.
