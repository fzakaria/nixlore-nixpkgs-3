From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Geany: Support for GTK2 and GTK3
Date: Tue, 15 Jan 2019 20:22:49 +0000
Message-ID: <53409.c454537474@nixpkgs.nixlore.dev>
In-Reply-To: <53409@nixpkgs.nixlore.dev>
References: <53409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53409#issuecomment-454537474
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When building with GTK3, we will also need to add `wrapGAppsHook` to dependencies so the relevant settings can be found.
