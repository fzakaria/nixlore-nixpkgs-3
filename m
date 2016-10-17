From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Make `overridePackages` extend rather than replace existing overrides
Date: Mon, 17 Oct 2016 18:44:44 +0000
Message-ID: <19496.c254296358@nixpkgs.nixlore.dev>
In-Reply-To: <19496@nixpkgs.nixlore.dev>
References: <19496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19496#issuecomment-254296358
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cstrahan I agree it would be nice to standardize on `extend`, but I fear its less obvious without the `packages` that `extend` isn't itself some package. I think the real long term solution is not sticking with the current name, but separating actual packages from utility functions in nixpkgs's top-level, in which case we can and should use `extend` for consistency.
