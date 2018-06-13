From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcxxabi: use cmake as native build input
Date: Wed, 13 Jun 2018 00:29:16 +0000
Message-ID: <41900.c396775921@nixpkgs.nixlore.dev>
In-Reply-To: <41900@nixpkgs.nixlore.dev>
References: <41900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41900#issuecomment-396775921
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually I was able to just use nativeBuildInputs for cmake. @ericson2314 does this look okay to you? I'll let you decide to merge it.
