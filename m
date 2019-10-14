From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: envoy is out of date
Date: Mon, 14 Oct 2019 15:56:48 +0000
Message-ID: <49574.c541763303@nixpkgs.nixlore.dev>
In-Reply-To: <49574@nixpkgs.nixlore.dev>
References: <49574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49574#issuecomment-541763303
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Envoy being out of date also seems to be the only reason we're still shipping a `bazel_0_4`. However, `bazel_0_4` is marked as broken, so it doesn't seem to be possible to build `envoy` either.

It might be the best to just remove that package instead of keeping broken stuff.

@cstrahan, do you have another more recent version (upstream is at 1.11.2 nowadays) packaged somewhere?
