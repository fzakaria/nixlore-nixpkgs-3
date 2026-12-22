From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/71] ocamlPackages: enable strictDeps/structuredAttrs for mkDerivation
Date: Tue, 22 Dec 2026 19:56:24 +0000
Message-ID: <605990.rc5023107618@nixpkgs.nixlore.dev>
In-Reply-To: <605990.patch.f79989fa4e55@nixpkgs.nixlore.dev>
References: <605990@nixpkgs.nixlore.dev> <605990.patch.f79989fa4e55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605990#discussion_r5023107618
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222195624.QJRoolA7th0BfXZsNmQKj3y8--WjnjVkqsS3wOAARZg@z>

> diff --git a/pkgs/development/ocaml-modules/gg/default.nix b/pkgs/development/ocaml-modules/gg/default.nix
> @@ -49,4 +48,4 @@ stdenv.mkDerivation {
>      maintainers = [ lib.maintainers.jirkamarsik ];
>      broken = !(lib.versionAtLeast ocaml.version "4.08");

```suggestion
```
