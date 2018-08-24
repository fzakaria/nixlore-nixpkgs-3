From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-sdk-cpp: 1.4.82 -> 1.5.17
Date: Fri, 24 Aug 2018 23:58:28 +0000
Message-ID: <45614.c415911257@nixpkgs.nixlore.dev>
In-Reply-To: <45614@nixpkgs.nixlore.dev>
References: <45614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45614#issuecomment-415911257
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45614&attempt_id=b9f45876-3496-42f0-bf86-8b41d4c05ade)

Attempted: nix, osquery

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/xq1rbknifimm9ryirg6rj042wb4pg144-osquery-3.2.9
shrinking /nix/store/xq1rbknifimm9ryirg6rj042wb4pg144-osquery-3.2.9/bin/osqueryd
shrinking /nix/store/xq1rbknifimm9ryirg6rj042wb4pg144-osquery-3.2.9/bin/osqueryi
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/xq1rbknifimm9ryirg6rj042wb4pg144-osquery-3.2.9/bin
patching script interpreter paths in /nix/store/xq1rbknifimm9ryirg6rj042wb4pg144-osquery-3.2.9
/nix/store/xq1rbknifimm9ryirg6rj042wb4pg144-osquery-3.2.9/etc/init.d/osqueryd: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/xq1rbknifimm9ryirg6rj042wb4pg144-osquery-3.2.9...
/nix/store/5wn0drbbpwk8ag8zpimchnkzvxv5j94v-nix-2.0.4
/nix/store/xq1rbknifimm9ryirg6rj042wb4pg144-osquery-3.2.9
```
