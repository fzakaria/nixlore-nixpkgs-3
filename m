From: "rickynils" <rickynils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add help flag to nix-prefetch-git
Date: Mon, 16 Nov 2015 11:02:57 +0000
Message-ID: <10998.c156994769@nixpkgs.nixlore.dev>
In-Reply-To: <10998@nixpkgs.nixlore.dev>
References: <10998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10998#issuecomment-156994769
X-GitHub-Login: rickynils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The change works fine, but unfortunately this triggers a mass-rebuild, since all `fetchgit` derivations will be rebuilt (!) @edolstra do you have any suggestions? Should we have separate scripts for internal nixpkgs use and for end-user usage?
