From: "philandstuff" <philandstuff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bazel is not supported on darwin
Date: Mon, 19 Dec 2016 20:38:36 +0000
Message-ID: <20579.c268071784@nixpkgs.nixlore.dev>
In-Reply-To: <20579@nixpkgs.nixlore.dev>
References: <20579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20579#issuecomment-268071784
X-GitHub-Login: philandstuff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

today the build changed from "dependency failed" to "failed".  It seems there hasn't been a successful hydra build of bazel (x86_64-linux) since september: https://hydra.nixos.org/build/45076997

I'm listed as maintainer but I don't really understand the current implementation.
