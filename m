From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Patch gobjectIntrospection to use GI_GIR_PATH
Date: Sun, 26 Jan 2025 14:02:11 +0000
Message-ID: <32790.c2614437553@nixpkgs.nixlore.dev>
In-Reply-To: <32790@nixpkgs.nixlore.dev>
References: <32790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32790#issuecomment-2614437553
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the record, support for `GI_GIR_PATH` has been since implemented upstream: https://gitlab.gnome.org/GNOME/gobject-introspection/-/merge_requests/258

So switching the setup hook might be useful for stuff like https://github.com/NixOS/nixpkgs/pull/373562
