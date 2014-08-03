From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make NIX_PATH configurable
Date: Sun, 03 Aug 2014 13:57:09 +0000
Message-ID: <3440.c50991118@nixpkgs.nixlore.dev>
In-Reply-To: <3440@nixpkgs.nixlore.dev>
References: <3440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3440#issuecomment-50991118
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Try `environment.sessionVariables.NIX_PATH = mkForce [ ... ]`.
