From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SSH substituter with nologin as shell should not result in serialized integer error
Date: Thu, 23 Sep 2021 16:06:36 +0000
Message-ID: <37287.c925952875@nixpkgs.nixlore.dev>
In-Reply-To: <37287@nixpkgs.nixlore.dev>
References: <37287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37287#issuecomment-925952875
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Made https://github.com/NixOS/nix/pull/5290 to show a better error message. But I feel that `nologin` should print its message to stderr instead of stdout...
