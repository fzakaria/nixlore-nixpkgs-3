From: "britter" <britter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] maven: 3.10.2 -> 3.10.3
Date: Thu, 10 Dec 2026 15:59:43 +0000
Message-ID: <600379.c7591999652@nixpkgs.nixlore.dev>
In-Reply-To: <600379@nixpkgs.nixlore.dev>
References: <600379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600379#issuecomment-7591999652
X-GitHub-Login: britter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210155943.EUi4DCdCMX6E2nA-3_mGKWCU2mkIGBXfYGBQsI_0Zm0@z>

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 600379 --package exificient --package h2 --package apgdiff --package maven --package joularjx --package cfr --package zxing --package mariadb --package lemminx --package checkstyle --package secp256k1-jdk --package jsign`
Commit: `3b65a4ad30334a3c47b9e43d43120ada856977a5`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- secp256k1-jdk

  ✅ 11 packages built:

- checkstyle
- cfr
- h2
- apgdiff
- exificient
- joularjx
- maven
- jsign
- zxing
- mariadb
- lemminx

---

secp256k1-jdk
<pre>[INFO] secp-bitcoinj ...................................... SKIPPED
[INFO] secp-integration-test .............................. SKIPPED
[INFO] secp-examples-java ................................. SKIPPED
[INFO] secp-examples-kotlin ............................... SKIPPED
[ERROR] secp256k1-jdk ...................................... FAILURE [  0.635 s]
[INFO] ------------------------------------------------------------------------
[ERROR] BUILD FAILURE
[INFO] ------------------------------------------------------------------------
[INFO] Total time:  0.773 s
[INFO] Finished at: 2026-12-10T15:58:47Z
[INFO] ------------------------------------------------------------------------
[ERROR] Failed to execute goal org.apache.maven.plugins:maven-javadoc-plugin:3.12.0:jar (attach-javadocs) on project secp256k1-jdk: Execution attach-javadocs of goal org.apache.maven.plugins:maven-javadoc-plugin:3.12.0:jar failed: Plugin org.apache.maven.plugins:maven-javadoc-plugin:3.12.0 or one of its dependencies could not be resolved:
[ERROR] 	Failed to read artifact descriptor for org.apache.commons:commons-lang3:jar:3.11
[ERROR] -&gt; [Help 1]
[ERROR]
[ERROR] To see the full stack trace of the errors, re-run Maven with the -e switch.
[ERROR] Re-run Maven using the -X switch to enable full debug logging.
[ERROR]
[ERROR] For more information about the errors and possible solutions, please read the following articles:
[ERROR] [Help 1] http://cwiki.apache.org/confluence/display/MAVEN/PluginResolutionException</pre>
