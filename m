From: "emanueleperuffo" <emanueleperuffo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnomeExtensions.caffeine: init at revision unstable-2017-06-21
Date: Tue, 27 Jun 2017 17:07:52 +0000
Message-ID: <26901.c311422822@nixpkgs.nixlore.dev>
In-Reply-To: <26901@nixpkgs.nixlore.dev>
References: <26901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26901#issuecomment-311422822
X-GitHub-Login: emanueleperuffo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh ok.
I'll update

On 27 Jun. 2017 7:04 pm, "Jörg Thalheim" <notifications@github.com> wrote:

*@Mic92* commented on this pull request.
------------------------------

In pkgs/desktops/gnome-3/extensions/caffeine/default.nix
<https://github.com/NixOS/nixpkgs/pull/26901#discussion_r124335395>:

> @@ -0,0 +1,36 @@
+{ stdenv, fetchFromGitHub, glib, gettext, bash }:
+
+stdenv.mkDerivation rec {
+  name = "gnome-shell-extension-caffeine-${version}";
+  version = "ce0d0d4d3a9fed4b35b82cf59609a00502862271";

We prefer unstable-<year>-<month>-<day> as version number for projects
without releases over git hashes, as the first scheme is sortable, when
updating packages with nix-env.

—
You are receiving this because you authored the thread.
Reply to this email directly, view it on GitHub
<https://github.com/NixOS/nixpkgs/pull/26901#pullrequestreview-46615064>,
or mute the thread
<https://github.com/notifications/unsubscribe-auth/AE2XZUbK-Q2WnYlj81ARTxejSV-ZOV8xks5sITXWgaJpZM4OGkYc>
.
