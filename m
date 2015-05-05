From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Doc dontDisableStatic variable to configure stage
Date: Tue, 05 May 2015 20:06:15 +0000
Message-ID: <7711.c99205479@nixpkgs.nixlore.dev>
In-Reply-To: <7711@nixpkgs.nixlore.dev>
References: <7711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7711#issuecomment-99205479
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's a good question. In the context of Nix, those variables should be set to `true` and `false`. In the shell script that runs the builder, however, their values will be non-empty/empty. Hmm .... the change seems seems beyond the scope of this PR, so I guess it's better to stick to the non-empty thing the rest of the manual has been using already.
