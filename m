From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] releaseTools: add channel function
Date: Fri, 12 Aug 2016 08:45:45 +0000
Message-ID: <17681.c239393399@nixpkgs.nixlore.dev>
In-Reply-To: <17681@nixpkgs.nixlore.dev>
References: <17681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17681#issuecomment-239393399
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A few notes:
- it's also wise to add `mkChannelWithNixpkgs` as it's useful to tie upstream with custom expressions (as they were tested together)
- needs documentation how it's used together with Hydra
- versioning is still not bullet proof, in general I'd like the versioning to include upstream nixpkgs version as well as custom channel version
- I'll be deploying machines as part of this workflow in following weeks, see https://github.com/snabblab/snabblab-nixos/pull/39 for progress
