From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xcpretty init
Date: Sun, 25 Nov 2018 10:54:51 +0000
Message-ID: <48494.c441431544@nixpkgs.nixlore.dev>
In-Reply-To: <48494@nixpkgs.nixlore.dev>
References: <48494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48494#issuecomment-441431544
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It should live under `pkgs/development/tools` instead of `pkgs/tools/admin`

Change the call from `all-packages.nix` accordingly.
And its position in the file: there is a `### DEVELOPMENT / TOOLS` section
