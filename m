From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] inkscape: 0.92.5 -> 1.0
Date: Sat, 04 Jul 2020 17:51:16 +0000
Message-ID: <85169.c653793890@nixpkgs.nixlore.dev>
In-Reply-To: <85169@nixpkgs.nixlore.dev>
References: <85169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85169#issuecomment-653793890
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased (fixing the conflicts) and added `glib` to `nativeBuildInputs`. It looks like it adds `$GSETTINGS_SCHEMAS_PATH` to the build environment at least.

**Edit:** also added gdk-pixbuf for setting `GDK_PIXBUF_MODULE_FILE`.
