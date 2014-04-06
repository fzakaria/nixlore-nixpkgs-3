From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boolector: add version 1.5 and 1.6
Date: Sun, 06 Apr 2014 18:47:57 +0000
Message-ID: <2150.c39676548@nixpkgs.nixlore.dev>
In-Reply-To: <2150@nixpkgs.nixlore.dev>
References: <2150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2150#issuecomment-39676548
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe the defaultness of 1.5 should be reflected by marking 1.6 as `lowPrio`? Without that, `nix-env -i boolector` will install 1,6 by defaultl
