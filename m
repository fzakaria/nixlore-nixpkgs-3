From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] sourcehut: init
Date: Sat, 06 Apr 2019 14:34:16 +0000
Message-ID: <54425.c480508950@nixpkgs.nixlore.dev>
In-Reply-To: <54425@nixpkgs.nixlore.dev>
References: <54425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54425#issuecomment-480508950
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pushed to fix conflict, build has problems right now, among which `pgpy` has a broken test, `cairosvg` has dependency issues, and `*srht` also issues since it can't seem to find `sassc` from `buildInputs`.
