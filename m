From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stage-1.nix fails to be built on nixos-unstable-small
Date: Wed, 20 Jun 2018 16:28:57 +0000
Message-ID: <42276.c398813115@nixpkgs.nixlore.dev>
In-Reply-To: <42276@nixpkgs.nixlore.dev>
References: <42276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42276#issuecomment-398813115
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW since I went and checked, the bug which only now surfaced has probably existed only since 897b7c7e9b45c6cb272f3221a28f2e5529a52e19 which is not in any release branch, so no need to cherry-pick anything.
