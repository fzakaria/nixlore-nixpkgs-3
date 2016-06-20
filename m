From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell: cache intermediate files
Date: Mon, 20 Jun 2016 08:46:06 +0000
Message-ID: <16336.c227083756@nixpkgs.nixlore.dev>
In-Reply-To: <16336@nixpkgs.nixlore.dev>
References: <16336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16336#issuecomment-227083756
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That would be a tool like `ccache`, but for Haskell, I suppose. This seems a little out of the scope of Nix to be honest, and I don't believe that anyone would work on such a feature in the foreseeable future.
