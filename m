From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tilingnome: init at 2019-01-18
Date: Fri, 05 Apr 2019 09:43:06 +0000
Message-ID: <58980.c480214545@nixpkgs.nixlore.dev>
In-Reply-To: <58980@nixpkgs.nixlore.dev>
References: <58980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58980#issuecomment-480214545
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe something like `meta.broken = lib.versionAtLeast gnome3.gnome-shell "3.31"`
