From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyditz: init at 0.10.3
Date: Fri, 17 May 2019 09:39:40 +0000
Message-ID: <49637.c493391734@nixpkgs.nixlore.dev>
In-Reply-To: <49637@nixpkgs.nixlore.dev>
References: <49637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49637#issuecomment-493391734
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

you need to add setuptools_scm to the buildInputs, look at  pkgs/applications/misc/plover/default.nix for instance
