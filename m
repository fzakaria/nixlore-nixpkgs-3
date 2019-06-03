From: "guibou" <guibou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs implicit global configuration file is an hidden source of non reproducibility
Date: Mon, 03 Jun 2019 08:16:09 +0000
Message-ID: <62513.c498158683@nixpkgs.nixlore.dev>
In-Reply-To: <62513@nixpkgs.nixlore.dev>
References: <62513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62513#issuecomment-498158683
X-GitHub-Login: guibou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The same is true for `overlays` setting which will be read from the global configuration file too. I updated my description accordingly.
