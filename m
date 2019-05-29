From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] recurseIntoAttrs of coqPackages
Date: Wed, 29 May 2019 13:34:03 +0000
Message-ID: <62217.c496938733@nixpkgs.nixlore.dev>
In-Reply-To: <62217@nixpkgs.nixlore.dev>
References: <62217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62217#issuecomment-496938733
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`coqPackages` already has `recurseIntoAttrs`. What prevents hydra from building them is the call to `dontDistribute`.
