From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Fix gobject-introspection, and package gnome-builder and dependencies
Date: Sun, 29 Jul 2018 08:54:13 +0000
Message-ID: <44187.c408662057@nixpkgs.nixlore.dev>
In-Reply-To: <44187@nixpkgs.nixlore.dev>
References: <44187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44187#issuecomment-408662057
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```diff
$ less $(nix-build -A atk.dev)/share/gir-1.0/Atk-1.0.gir | grep shared
             shared-library="libatk-1.0.so.0"
```

Does not look working to me. We want absolute paths.
