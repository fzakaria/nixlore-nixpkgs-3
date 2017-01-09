From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] RFC: More common updater script implementations
Date: Mon, 09 Jan 2017 14:36:20 +0000
Message-ID: <21766.c271299320@nixpkgs.nixlore.dev>
In-Reply-To: <21766@nixpkgs.nixlore.dev>
References: <21766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21766#issuecomment-271299320
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks basically good to me. Having a 90-line shell script full of grep/sed magic is not ideal but that could be improved in the future. (I'm thinking that ideally, we would have `nix edit-attr` command that would use the evaluator's knowledge of position info in the AST. That could also be useful for editing NixOS configurations programmatically...)
