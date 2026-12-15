From: "appsforartists" <appsforartists@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gitlab: 19.5.11 -> 19.6.4
Date: Tue, 15 Dec 2026 22:01:34 +0000
Message-ID: <602647.c7751277666@nixpkgs.nixlore.dev>
In-Reply-To: <602647@nixpkgs.nixlore.dev>
References: <602647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602647#issuecomment-7751277666
X-GitHub-Login: appsforartists
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261215220134.IFI5c_IAruym9LzJr7Vo-mM2v8Q2ZvgxGhmTquPD7SI@z>

`nix-build nixosTests.gitlab.gitlab` should pass now.

`gitlab-assets` migrated to from Webpack to rspack (a Rust rewrite that goes faster).
