From: "tredontho" <tredontho@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] universal-ctags: Add jansson dependency
Date: Tue, 01 Oct 2019 18:24:06 +0000
Message-ID: <70199.c537165837@nixpkgs.nixlore.dev>
In-Reply-To: <70199@nixpkgs.nixlore.dev>
References: <70199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70199#issuecomment-537165837
X-GitHub-Login: tredontho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried building with sandboxing, but it built and exited very quickly, so I'm not sure that I did it correctly.  This is what I ran: `nix-build --option sandbox true -A universal-ctags` from the `nixpkgs` root directory.  I was able to use the generated binary to generate a JSON tags file as desired.  Please let me know what else I can do to get this merged.
