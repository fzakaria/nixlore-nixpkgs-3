From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cups: enable compiling with musl
Date: Mon, 21 Oct 2019 21:56:14 +0000
Message-ID: <71575.c544725017@nixpkgs.nixlore.dev>
In-Reply-To: <71575@nixpkgs.nixlore.dev>
References: <71575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71575#issuecomment-544725017
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That being said, removing systemd in case of building with musl might be a good workaround for now, but having a musl-based systemd might become interesting for NixOS-on-whatever-device setups :-)
