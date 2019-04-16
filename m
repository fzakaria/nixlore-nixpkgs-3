From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ibus-packages.mozc: pin to protobuf 3.6 (fixes build breakage at HEAD)
Date: Tue, 16 Apr 2019 19:59:44 +0000
Message-ID: <59662.c483821272@nixpkgs.nixlore.dev>
In-Reply-To: <59662@nixpkgs.nixlore.dev>
References: <59662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59662#issuecomment-483821272
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I fixed a similar but different problem: `protobufc` has unreleased upstream fix for a _different_ `protobuf` API change.
