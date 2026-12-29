From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lightcraft: add macOS bundle
Date: Tue, 29 Dec 2026 01:41:19 +0000
Message-ID: <582001.c8170738460@nixpkgs.nixlore.dev>
In-Reply-To: <582001@nixpkgs.nixlore.dev>
References: <582001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582001#issuecomment-8170738460
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 582001`
Commit: `7b60fa9037804df667e323751f685dddfe0ce208`

---
### `aarch64-darwin`

  ❌ 1 package failed to build:

- lightcraft

---

lightcraft
<pre>parsing Mach-O
writing Mach-O to /nix/store/zq9b2064jwivry47g199fdrxlf80qfjr-lightcraft-0.22.0/Applications/LightCraft.app/Contents/MacOS/LightCraft
adding code signature flag CodeSignatureFlags(RUNTIME) to main signing target
setting entitlements XML for main signing target from path /nix/var/nix/builds/nix-817-1750701968/source/packaging/macos/entitlements.plist
signing /nix/store/zq9b2064jwivry47g199fdrxlf80qfjr-lightcraft-0.22.0/Applications/LightCraft.app in place
signing bundle at /nix/store/zq9b2064jwivry47g199fdrxlf80qfjr-lightcraft-0.22.0/Applications/LightCraft.app
signing bundle at /nix/store/zq9b2064jwivry47g199fdrxlf80qfjr-lightcraft-0.22.0/Applications/LightCraft.app into /nix/store/zq9b2064jwivry47g199fdrxlf80qfjr-lightcraft-0.22.0/Applications/LightCraft.app
signing main executable Contents/MacOS/LightCraft
making symlink relative: /nix/store/zq9b2064jwivry47g199fdrxlf80qfjr-lightcraft-0.22.0/Applications/LightCraft.app/Contents/MacOS/LightCraft
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
Executing versionCheckPhase
Did not find version 0.22.0 in the output of the command /nix/store/zq9b2064jwivry47g199fdrxlf80qfjr-lightcraft-0.22.0/bin/lightcraft --version
dyld[4085]: Library not loaded: {{storeDir}}/lib/libiconv.2.dylib
  Referenced from: &lt;3B0C122D-4FA3-3EF0-97BA-81543A144C27&gt; {{storeDir}}/bin/lightcraft
  Reason: tried: &#x27;{{storeDir}}/lib/libiconv.2.dylib&#x27; (code signature in &lt;F163AF34-3DB5-30F6-B86E-2EAFD2E9DF42&gt; &#x27;{{storeDir}}/lib/libiconv.2.dylib&#x27; not valid for use in process: mapping process and mapped file (non-platform) have different Team IDs)
Did not find version 0.22.0 in the output of the command /nix/store/zq9b2064jwivry47g199fdrxlf80qfjr-lightcraft-0.22.0/bin/lightcraft --help
dyld[4091]: Library not loaded: {{storeDir}}/lib/libiconv.2.dylib
  Referenced from: &lt;3B0C122D-4FA3-3EF0-97BA-81543A144C27&gt; {{storeDir}}/bin/lightcraft
  Reason: tried: &#x27;{{storeDir}}/lib/libiconv.2.dylib&#x27; (code signature in &lt;F163AF34-3DB5-30F6-B86E-2EAFD2E9DF42&gt; &#x27;{{storeDir}}/lib/libiconv.2.dylib&#x27; not valid for use in process: mapping process and mapped file (non-platform) have different Team IDs)</pre>
