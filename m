From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] crumbs: init at version 0.0.3
Date: Sun, 14 Apr 2019 12:21:32 +0000
Message-ID: <58960.c482962765@nixpkgs.nixlore.dev>
In-Reply-To: <58960@nixpkgs.nixlore.dev>
References: <58960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58960#issuecomment-482962765
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would not expect `automakeFlags` to do anything, it is not defined in `nixpkgs`.

It looks like they have pre-generated `./configure` script in the repo so autotools should not be needed at all, unless the script is incorrectly generated and we need to re-generate it.
