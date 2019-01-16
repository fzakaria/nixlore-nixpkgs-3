From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flatpak: 1.1.2 -> 1.1.3
Date: Wed, 16 Jan 2019 16:56:51 +0000
Message-ID: <54061.c454855371@nixpkgs.nixlore.dev>
In-Reply-To: <54061@nixpkgs.nixlore.dev>
References: <54061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54061#issuecomment-454855371
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/flatpak/flatpak/releases/tag/1.1.3

Apparently appstream-glib is still needed by something:

https://github.com/flatpak/flatpak/blob/1.1.3/configure.ac#L273
