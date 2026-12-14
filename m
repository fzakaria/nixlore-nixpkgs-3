From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openapi-generator-cli: 7.27.0 -> 7.29.0
Date: Mon, 14 Dec 2026 23:44:28 +0000
Message-ID: <602185.c7717773589@nixpkgs.nixlore.dev>
In-Reply-To: <602185@nixpkgs.nixlore.dev>
References: <602185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602185#issuecomment-7717773589
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214234428.tcMG8K4jaG2c2LtQ3f74t6eyPBjpZ9tNkMX2aRKmpck@z>

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 602185 --additional-package openapi-generator-cli.tests`
Commit: `33f9ea6ba81defd854748ef1055da2c26c605571`

---
### `x86_64-linux`

  ❌ 4 packages failed to build:

- authentik-outposts.ldap
- authentik-outposts.proxy
- authentik-outposts.radius
- authentik

  ✅ 1 test built:

- openapi-generator-cli.tests.example

  ✅ 2 packages built:

- openapi-generator-cli
- warpgate

---
### `aarch64-linux`

  ❌ 4 packages failed to build:

- authentik-outposts.ldap
- authentik-outposts.proxy
- authentik-outposts.radius
- authentik

  ✅ 1 test built:

- openapi-generator-cli.tests.example

  ✅ 2 packages built:

- openapi-generator-cli
- warpgate

---
### `aarch64-darwin`

  ✅ 1 test built:

- openapi-generator-cli.tests.example

  ✅ 2 packages built:

- openapi-generator-cli
- warpgate

---

Error logs: `x86_64-linux`

authentik-outposts.ldap
<pre>https://attic.home.arpa/default/rz3zc748ay2bgp40ddikw9d2p7dn56c8.narinfo
https://cache.ihar.dev/github/rz3zc748ay2bgp40ddikw9d2p7dn56c8.narinfo
https://cache.nixos.org/rz3zc748ay2bgp40ddikw9d2p7dn56c8.narinfo
https://cache.nixos.org/nar/1zpigr18bzqbsnkd7z2xrm4yq5s83779hz1h0h49ls0jhmkwwl0i.nar.zst
https://attic.home.arpa/default/yzc4860kp8zjx1025ydfhadx7pww5ndw.narinfo
Running phase: unpackPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;unpackPhase&quot;}
unpacking source archive /nix/store/jaq28kr4d60di5sz6d2mjhvz2rkp8n20-source
source root is source
Running phase: patchPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;patchPhase&quot;}
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;updateAutotoolsGnuConfigScriptsPhase&quot;}
Running phase: configurePhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;configurePhase&quot;}
Finished authentikApiGoVendorHook
Running phase: buildPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;buildPhase&quot;}
Building subPackage ./cmd/ldap
packages/client-go/model_challenge_types.go:17:2: cannot find module providing package gopkg.in/validator.v2: import lookup disabled by -mod=vendor</pre>

authentik-outposts.proxy
<pre>https://attic.home.arpa/default/nar/8fc42g3fjkyy8fzi65ly0gssnsc14fic.nar
https://cache.nixos.org/nar/125q6bypm633ybgv0zihya1gqn6wls939hinrsxjbfgg7375fxzw.nar.zst
https://cache.nixos.org/nar/1zpigr18bzqbsnkd7z2xrm4yq5s83779hz1h0h49ls0jhmkwwl0i.nar.zst
https://attic.home.arpa/default/nar/xyi71qqygdx36hfdqq18yyaaxz1kwnlm.nar
https://cache.ihar.dev/github/a3v970243bnc31sffqc617dgsmdvahwb.narinfo
Running phase: unpackPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;unpackPhase&quot;}
unpacking source archive /nix/store/jaq28kr4d60di5sz6d2mjhvz2rkp8n20-source
source root is source
Running phase: patchPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;patchPhase&quot;}
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;updateAutotoolsGnuConfigScriptsPhase&quot;}
Running phase: configurePhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;configurePhase&quot;}
Finished authentikApiGoVendorHook
Running phase: buildPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;buildPhase&quot;}
Building subPackage ./cmd/proxy
packages/client-go/model_challenge_types.go:17:2: cannot find module providing package gopkg.in/validator.v2: import lookup disabled by -mod=vendor</pre>

authentik-outposts.radius
<pre>https://cache.nixos.org/8fc42g3fjkyy8fzi65ly0gssnsc14fic.narinfo
https://nix-community.cachix.org/xyi71qqygdx36hfdqq18yyaaxz1kwnlm.narinfo
https://temp-cache.nix-community.org/xyi71qqygdx36hfdqq18yyaaxz1kwnlm.narinfo
https://cache.nixos.org/nar/1zpigr18bzqbsnkd7z2xrm4yq5s83779hz1h0h49ls0jhmkwwl0i.nar.zst
Running phase: unpackPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;unpackPhase&quot;}
unpacking source archive /nix/store/jaq28kr4d60di5sz6d2mjhvz2rkp8n20-source
source root is source
Running phase: patchPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;patchPhase&quot;}
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;updateAutotoolsGnuConfigScriptsPhase&quot;}
Running phase: configurePhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;configurePhase&quot;}
Finished authentikApiGoVendorHook
Running phase: buildPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;buildPhase&quot;}
Building subPackage ./cmd/radius
packages/client-go/model_challenge_types.go:17:2: cannot find module providing package gopkg.in/validator.v2: import lookup disabled by -mod=vendor</pre>

---

Error logs: `aarch64-linux`

authentik-outposts.ldap
<pre>https://cache.nixos.org/cq4aapfqc2accv4q3s3y0cpx9bkn09as.narinfo
https://cache.nixos.org/rz3zc748ay2bgp40ddikw9d2p7dn56c8.narinfo
https://cache.nixos.org/nar/05sp9japg9ziph7qdf362kffhchms68c1knq1bwyc663ajkm9vz9.nar.zst
https://cache.nixos.org/nar/1zpigr18bzqbsnkd7z2xrm4yq5s83779hz1h0h49ls0jhmkwwl0i.nar.zst
Running phase: unpackPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;unpackPhase&quot;}
unpacking source archive /nix/store/jaq28kr4d60di5sz6d2mjhvz2rkp8n20-source
source root is source
Running phase: patchPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;patchPhase&quot;}
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;updateAutotoolsGnuConfigScriptsPhase&quot;}
Running phase: configurePhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;configurePhase&quot;}
Finished authentikApiGoVendorHook
Running phase: buildPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;buildPhase&quot;}
Building subPackage ./cmd/ldap
packages/client-go/model_challenge_types.go:17:2: cannot find module providing package gopkg.in/validator.v2: import lookup disabled by -mod=vendor</pre>

authentik-outposts.proxy
<pre>https://cache.nixos.org/nar/1zpigr18bzqbsnkd7z2xrm4yq5s83779hz1h0h49ls0jhmkwwl0i.nar.zst
https://nix-community.cachix.org/gigch26qjzzwgnm8dcyh3w1ly5hm73kq.narinfo
https://temp-cache.nix-community.org/gigch26qjzzwgnm8dcyh3w1ly5hm73kq.narinfo
Running phase: unpackPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;unpackPhase&quot;}
unpacking source archive /nix/store/jaq28kr4d60di5sz6d2mjhvz2rkp8n20-source
source root is source
Running phase: patchPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;patchPhase&quot;}
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;updateAutotoolsGnuConfigScriptsPhase&quot;}
Running phase: configurePhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;configurePhase&quot;}
Finished authentikApiGoVendorHook
Running phase: buildPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;buildPhase&quot;}
Building subPackage ./cmd/proxy
packages/client-go/model_challenge_types.go:17:2: cannot find module providing package gopkg.in/validator.v2: import lookup disabled by -mod=vendor</pre>

authentik-outposts.radius
<pre>https://cache.nixos.org/nar/1zpigr18bzqbsnkd7z2xrm4yq5s83779hz1h0h49ls0jhmkwwl0i.nar.zst
https://nix-community.cachix.org/j9kiqwvlv6kx6jj3bb74875j2p5rnarz.narinfo
https://temp-cache.nix-community.org/j9kiqwvlv6kx6jj3bb74875j2p5rnarz.narinfo
Running phase: unpackPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;unpackPhase&quot;}
unpacking source archive /nix/store/jaq28kr4d60di5sz6d2mjhvz2rkp8n20-source
source root is source
Running phase: patchPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;patchPhase&quot;}
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;updateAutotoolsGnuConfigScriptsPhase&quot;}
Running phase: configurePhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;configurePhase&quot;}
Finished authentikApiGoVendorHook
Running phase: buildPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;buildPhase&quot;}
Building subPackage ./cmd/radius
packages/client-go/model_challenge_types.go:17:2: cannot find module providing package gopkg.in/validator.v2: import lookup disabled by -mod=vendor</pre>
