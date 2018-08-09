From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: symlink propagated docs
Date: Thu, 09 Aug 2018 10:35:25 +0000
Message-ID: <44558.c411714237@nixpkgs.nixlore.dev>
In-Reply-To: <44558@nixpkgs.nixlore.dev>
References: <44558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44558#issuecomment-411714237
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMHO the correct fix is to use `propagated-user-env-packages`.
