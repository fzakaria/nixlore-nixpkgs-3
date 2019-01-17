From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/desktops: deduplicate removePackagesByName
Date: Thu, 17 Jan 2019 09:21:07 +0000
Message-ID: <54124.c455100076@nixpkgs.nixlore.dev>
In-Reply-To: <54124@nixpkgs.nixlore.dev>
References: <54124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54124#issuecomment-455100076
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We only have `config`, `lib` and  `pkgs` in the scope. Previously we bound the function using `let` statement.
