From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rednotebook: 2.8 -> 2.11.1
Date: Fri, 26 Jul 2019 00:00:57 +0000
Message-ID: <64189.c515257232@nixpkgs.nixlore.dev>
In-Reply-To: <64189@nixpkgs.nixlore.dev>
References: <64189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64189#issuecomment-515257232
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar, my fix will break if `make_gobject_introspection_find_gir_files` is moved to `$targetOffset` (https://github.com/NixOS/nixpkgs/issues/56943#issuecomment-472568643). Should I list `gobject-introspection` in both `nativeBuildInputs` and `buildInputs`, or just disable `strictDeps`?
