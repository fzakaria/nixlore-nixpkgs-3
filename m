From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] json-glib: fixup darwin install_name
Date: Tue, 30 Jan 2018 21:19:27 +0000
Message-ID: <34431.c361737646@nixpkgs.nixlore.dev>
In-Reply-To: <34431@nixpkgs.nixlore.dev>
References: <34431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34431#issuecomment-361737646
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A similar patch would fix `mpd_clientlib`. That package is also built using `meson` and `ninja`. Maybe patching this build system would fix many packages at once.
