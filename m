From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Setting -u in stdenv to catch invalid variables
Date: Thu, 14 Sep 2017 16:34:06 +0000
Message-ID: <29296.c329538260@nixpkgs.nixlore.dev>
In-Reply-To: <29296@nixpkgs.nixlore.dev>
References: <29296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29296#issuecomment-329538260
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We need a `set -u` for everything but a set of variables that are allowed to be unset 😄
