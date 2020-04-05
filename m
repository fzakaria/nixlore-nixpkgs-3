From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whirlpool-gui: init at 0.10.1
Date: Sun, 05 Apr 2020 13:57:48 +0000
Message-ID: <83851.r387821585@nixpkgs.nixlore.dev>
In-Reply-To: <83851@nixpkgs.nixlore.dev>
References: <83851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83851#pullrequestreview-387821585
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I don't think Yarn has the vendoring lock approach the way Go/Rust/Bazel do, so packages there tend to generate and check-in thousands of lines of nix :) 

That said I haven't actually packaged anything in Yarn myself, so I'm not 100% sure.
