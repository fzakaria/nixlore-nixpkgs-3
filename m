From: "tadfisher" <tadfisher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gradle: `nix-build` failed but `nix-shell --run ` buildPhase commands success.
Date: Thu, 23 Feb 2023 01:10:26 +0000
Message-ID: <40423.c1441098421@nixpkgs.nixlore.dev>
In-Reply-To: <40423@nixpkgs.nixlore.dev>
References: <40423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40423#issuecomment-1441098421
X-GitHub-Login: tadfisher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For adventurers from the future, you can also add the `-Dorg.gradle.native=false` argument. Ideally our gradle could detect if it's in the sandbox and add that automatically.
