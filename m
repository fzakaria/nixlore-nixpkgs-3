From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] broken darwin packages (a)
Date: Wed, 12 Sep 2018 21:57:35 +0000
Message-ID: <46584.c420811514@nixpkgs.nixlore.dev>
In-Reply-To: <46584@nixpkgs.nixlore.dev>
References: <46584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46584#issuecomment-420811514
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46584&attempt_id=3eb9cb67-acec-45a0-bcd7-58f12c73c09e)

Attempted: alock, asio, asymptote, atlas, aws-okta, bitcoin-xt, ethsign

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/xsaf97p5ndv9fbq37dgqni46404ip28q-ethsign-0.8.2-bin
checking for references to /build in /nix/store/xsaf97p5ndv9fbq37dgqni46404ip28q-ethsign-0.8.2-bin...
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
/nix/store/hwdf5kn79zc6dw4kyv1ga3acvmiipcn1-alock-20170720
/nix/store/84mcjrj2x5gy3r315ry0acqd87cpzhfk-asio-1.12.1
/nix/store/jivkda61d8iqnn6h7y1k14kp6fafhhh4-asymptote-2.47
/nix/store/z9wrxh2kp9c18di9s2jq4fsr1pq88zw4-atlas-3.10.3
/nix/store/f3gkmcz485ypizjrjzqd8pjgddy7qc98-aws-okta-0.19.0-bin
/nix/store/vpzni4pd3p0hyl6fac3kdvvrq63pj8q1-bitcoin-xt-0.11H
/nix/store/xsaf97p5ndv9fbq37dgqni46404ip28q-ethsign-0.8.2-bin
```
