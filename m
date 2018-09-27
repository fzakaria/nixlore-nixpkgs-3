From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-unstable advanced despite timeouts in tested
Date: Thu, 27 Sep 2018 10:41:16 +0000
Message-ID: <47419.c425043759@nixpkgs.nixlore.dev>
In-Reply-To: <47419@nixpkgs.nixlore.dev>
References: <47419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47419#issuecomment-425043759
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've noticed that sometimes Hydra shows jobs as timed out even after the same package was successfully built as a dependency of another job. Could that be related?
