From: "jameysharp" <jameysharp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Fix gobject-introspection, and package gnome-builder and dependencies
Date: Mon, 30 Jul 2018 05:28:44 +0000
Message-ID: <44187.c408750964@nixpkgs.nixlore.dev>
In-Reply-To: <44187@nixpkgs.nixlore.dev>
References: <44187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44187#issuecomment-408750964
X-GitHub-Login: jameysharp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for these pointers. After carefully reading a lot of commits, I figured out how to make your patches to gobjectIntrospection and meson work. Since the result doesn't need to be based on staging, I've opened a new PR for that in #44217.
