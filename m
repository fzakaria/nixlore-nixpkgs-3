From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] omp: 19.8.6 -> 19.8.11
Date: Tue, 22 Dec 2026 21:34:23 +0000
Message-ID: <606099.c7968538275@nixpkgs.nixlore.dev>
In-Reply-To: <606099@nixpkgs.nixlore.dev>
References: <606099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606099#issuecomment-7968538275
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222213423.t1GeGAUr1c_22PsBPmkgygZkiYbaDACv2TFwMBY1pqM@z>

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 606099`
Commit: `823d84a96fcd6f9e83e5ff52b58674078efec83c`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- omp

---

omp
<pre>Building JS bundle
$ bun run gen:export-viewer &amp;&amp; bun run gen:bundle &amp;&amp; bun run gen:tool-views
$ bun --cwd=../collab-web run gen:export-viewer
$ bun scripts/build-export-viewer.ts
Generated export-viewer-43c68eefe79d99e952bf9d37d2043c847db225bb85dce94bc1dccb6ac1326cb5.js (816.5 KiB)
$ bun scripts/bundle-dist.ts
$ bun scripts/generate-client-bundle.ts --generate
$ bun run build.ts
Building dashboard client...
Build complete
Generated src/embedded-client.generated.txt
$ bun scripts/generate-client-bundle.ts --reset
Reset src/embedded-client.generated.txt
Bundled coding-agent CLI to /build/source/packages/coding-agent/dist/cli.js (21.01MB) in 1049ms
$ bun --cwd=../collab-web run gen:tool-views
$ bun scripts/build-tool-views.ts
buildPhase completed in 33 minutes 22 seconds
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
cp: cannot stat &#x27;python&#x27;: No such file or directory</pre>
