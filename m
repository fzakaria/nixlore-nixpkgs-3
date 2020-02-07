From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: gettext: refactor and split in multiple packages
Date: Fri, 07 Feb 2020 12:46:40 +0000
Message-ID: <79171.c583375214@nixpkgs.nixlore.dev>
In-Reply-To: <79171@nixpkgs.nixlore.dev>
References: <79171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79171#issuecomment-583375214
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Everything build using meson at least. And instltool should propagate msgfmt. I would be surprised if anything used the runtime.
