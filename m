From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hamrs-pro: 2.52.0 -> 2.55.0
Date: Wed, 07 Oct 2026 02:52:51 +0000
Message-ID: <571155.c6029907178@nixpkgs.nixlore.dev>
In-Reply-To: <571155@nixpkgs.nixlore.dev>
References: <571155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571155#issuecomment-6029907178
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261007025251.1-JlUswIlCLWS7BdkhIqtDu8PFsEPHhIsN8FjII4QBY@z>

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 571155 --tests`
Commit: `29c2126eb960c129dd5aa496df5c5d04bb2a072c`

---
### `aarch64-darwin`

  ❌ 1 package failed to build:

- hamrs-pro

---

hamrs-pro
<pre>Folders: 197
Files: 239
Size:       658654031
Compressed: 188449968
source root is .
setting SOURCE_DATE_EPOCH to timestamp 1790690539 of file &quot;./HAMRS
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
no Makefile or custom buildPhase, doing nothing
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
cp: missing destination file operand after &#x27;/nix/store/xvnz8a77f95ik3zagikdd2wgcfpcnj35-hamrs-pro-2.52.1/Applications&#x27;
Try &#x27;cp --help&#x27; for more information.</pre>
