From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flatpak: propagate glib and ostree
Date: Tue, 18 Feb 2020 00:08:08 +0000
Message-ID: <80384.c587210053@nixpkgs.nixlore.dev>
In-Reply-To: <80384@nixpkgs.nixlore.dev>
References: <80384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80384#issuecomment-587210053
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perhaps we should add `dev` output? Otherwise it propagates `glib.dev` into runtime closure.
