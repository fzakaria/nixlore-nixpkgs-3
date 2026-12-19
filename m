From: "PhiliPdB" <PhiliPdB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pymediainfo: 7.0.1 -> 8.0.0, python3Packages.knowit: 0.8.0 -> 0.8.2
Date: Sat, 19 Dec 2026 11:40:02 +0000
Message-ID: <604614.c7866319781@nixpkgs.nixlore.dev>
In-Reply-To: <604614@nixpkgs.nixlore.dev>
References: <604614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604614#issuecomment-7866319781
X-GitHub-Login: PhiliPdB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219114002.90t6HImH0DdDTsRj5MXSLdUqGw2h_YDkkJJdECOZakQ@z>

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review`
Commit: `2ec087277311f89dc85fadb2c125ea9a926f5b2b`

---
### `x86_64-linux`

  ❌ 6 packages failed to build:

- python314Packages.knowit
- python313Packages.knowit
- flexget
- python314Packages.subliminal
- mpvScripts.autosub
- python313Packages.subliminal

  ✅ 3 packages built:

- python314Packages.pymediainfo
- python313Packages.pymediainfo
- rapid-photo-downloader

---

knowit failure is reported upstream: https://github.com/ratoaq2/knowit/issues/262
