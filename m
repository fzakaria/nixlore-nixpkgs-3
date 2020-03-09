From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkg builds in nix-shell, but not in nix-env
Date: Mon, 09 Mar 2020 18:13:13 +0000
Message-ID: <82145.c596693638@nixpkgs.nixlore.dev>
In-Reply-To: <82145@nixpkgs.nixlore.dev>
References: <82145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82145#issuecomment-596693638
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You have an extra `.` on the first line of `buildPhase`.
