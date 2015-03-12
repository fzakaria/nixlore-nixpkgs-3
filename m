From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchgit: use leaveDotGit as input for the hash, i.e. rebuild if it changes
Date: Thu, 12 Mar 2015 19:40:03 +0000
Message-ID: <6700.c78587336@nixpkgs.nixlore.dev>
In-Reply-To: <6700@nixpkgs.nixlore.dev>
References: <6700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6700#issuecomment-78587336
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is the sha256 identical when you add the `leaveDotGit` or the `fetchSubmodules` arguments?  I can understand that if you leave the same sha256 fixed output, Nix will assume that we already have resolve this derivation, and that you have no need for fetching the same content.
