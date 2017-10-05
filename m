From: "danielfullmer" <danielfullmer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Keybase to 1.0.33
Date: Thu, 05 Oct 2017 00:01:16 +0000
Message-ID: <30098.c334322890@nixpkgs.nixlore.dev>
In-Reply-To: <30098@nixpkgs.nixlore.dev>
References: <30098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30098#issuecomment-334322890
X-GitHub-Login: danielfullmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd suggest adding `"kbfsgit/git-remote-keybase"` to `subPackages` in `kbfs/default.nix` to enable the new `git-remote-keybase` functionality described in https://keybase.io/blog/encrypted-git-for-everyone
