From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] erlang: cross compile support
Date: Sun, 03 Nov 2019 18:34:27 +0000
Message-ID: <58042.c549165460@nixpkgs.nixlore.dev>
In-Reply-To: <58042@nixpkgs.nixlore.dev>
References: <58042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58042#issuecomment-549165460
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Per https://github.com/NixOS/nixpkgs/pull/58042/files#r292261100 we should get rid of most of the `buildPackges.` in the `nativeBuildInputs` list except for the weird misbehaving XSLT, and leave a TODO for it.
