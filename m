From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/gitlab: Fix state directory permissions, clean up initializers directory
Date: Thu, 03 Oct 2019 16:32:24 +0000
Message-ID: <68721.c538022295@nixpkgs.nixlore.dev>
In-Reply-To: <68721@nixpkgs.nixlore.dev>
References: <68721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68721#issuecomment-538022295
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've pushed one additional commit that cleans up the `config/initializers` directory, rebased on master and tested it without any issues. This addresses the concern raised by @bgamari in https://github.com/NixOS/nixpkgs/pull/70216#issuecomment-537646392.

@globin Do you have any issues with the current approach or could this be merged?
