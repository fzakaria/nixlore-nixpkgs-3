From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] RFC: More common updater script implementations
Date: Fri, 13 Jan 2017 12:39:02 +0000
Message-ID: <21766.c272434127@nixpkgs.nixlore.dev>
In-Reply-To: <21766@nixpkgs.nixlore.dev>
References: <21766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21766#issuecomment-272434127
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, thank you for the feedback. I've now moved this to `pkgs/common-updater/scripts.nix`, with the intention of placing the `mkUpdateScript` function Eelco proposed into `pkgs/common-updater/default.nix` later on. I have some ideas (and unfinished code) on the overall structure and things like common implementation for updating a `fetchFromGitHub` package to the latest tag in the repository that I will try to polish up soon-ish.
