From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] squashfuse: init at 0.1.101
Date: Fri, 09 Feb 2018 15:23:21 +0000
Message-ID: <34663.c364464078@nixpkgs.nixlore.dev>
In-Reply-To: <34663@nixpkgs.nixlore.dev>
References: <34663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34663#issuecomment-364464078
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please don't reintroduce that `mkFlag` / `shouldUsePkg` stuff. I once spent a whole day getting rid of that stuff (see https://github.com/NixOS/nixpkgs/commits/5d8fe045b6376851c33a1c772cfe46882411cd21) and don't want to do it again.

See https://github.com/NixOS/nixpkgs/commit/25a148fa196b944b3f134527da87e43d88c066f9#commitcomment-11464463 for objections to the `mkFlag` / `shouldUsePkg` style.
