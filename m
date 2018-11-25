From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] update.nix: Run update scripts in parallel
Date: Sun, 25 Nov 2018 22:33:38 +0000
Message-ID: <50977.c441479977@nixpkgs.nixlore.dev>
In-Reply-To: <50977@nixpkgs.nixlore.dev>
References: <50977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50977#issuecomment-441479977
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One thing I do not like about this is that `KeyboardInterrupt` does not work very well with threads.
