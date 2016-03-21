From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grive2: init at 0.5.0
Date: Mon, 21 Mar 2016 00:25:19 +0000
Message-ID: <14095.c199069023@nixpkgs.nixlore.dev>
In-Reply-To: <14095@nixpkgs.nixlore.dev>
References: <14095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14095#issuecomment-199069023
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To force a re-build (e.g., with sandboxing enabled), you can do `nix-store --delete result` where result is a store path.
