From: "jgillich" <jgillich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to install cargo subcommands with nix?
Date: Fri, 29 Apr 2016 10:58:29 +0000
Message-ID: <15003.c215684144@nixpkgs.nixlore.dev>
In-Reply-To: <15003@nixpkgs.nixlore.dev>
References: <15003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15003#issuecomment-215684144
X-GitHub-Login: jgillich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, exactly. It also works with packages installed via nix (like rustfmt, which comes with a `cargo-fmt` binary).
