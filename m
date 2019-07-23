From: "u-quark" <u-quark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel-buildtools: 0.22.0 -> 0.28.0
Date: Tue, 23 Jul 2019 15:03:59 +0000
Message-ID: <65277.c514250282@nixpkgs.nixlore.dev>
In-Reply-To: <65277@nixpkgs.nixlore.dev>
References: <65277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65277#issuecomment-514250282
X-GitHub-Login: u-quark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Profpatsch Is CI working now? I added back the `github.com/google/skylark` as a dependency, that was what was failing before. Not sure why go2nix did not pick this up. This is the latest version of that library (it has been renamed to https://github.com/google/starlark-go but the code still references `github.com/google/skylark`).
