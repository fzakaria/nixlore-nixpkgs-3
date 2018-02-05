From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Lamdu editor packaging
Date: Mon, 05 Feb 2018 14:46:30 +0000
Message-ID: <34620.c363105369@nixpkgs.nixlore.dev>
In-Reply-To: <34620@nixpkgs.nixlore.dev>
References: <34620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34620#issuecomment-363105369
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it doesn't matter much where those Nix files are located in the Nixpkgs tree. You can put them wherever you feel is appropriate.

The easiest solution from a packaging point-of-view would be to upload libraries to Hackage. Then they'd be packaged for Nix automatically.
