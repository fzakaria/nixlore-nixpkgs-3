From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [wip] appimageTools: add a new buildAppImage wrapper
Date: Wed, 11 Mar 2020 23:47:44 +0000
Message-ID: <82158.c597935309@nixpkgs.nixlore.dev>
In-Reply-To: <82158@nixpkgs.nixlore.dev>
References: <82158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82158#issuecomment-597935309
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bignaux please keep this PR focused on the actual thing it's proposing - otherwise it becomes harder to review.

As explained in https://github.com/NixOS/nixpkgs/pull/82158#discussion_r391330934, I don't really see the point of adding a `appimage-packages.nix`, but some shared tooling that helps avoiding some of the repetitive boilerplate when building a package out an appimage might help -

I'd propose closing this PR, and refactoring some of the existing derivations that already extract appimages to use the tooling you propose. That'd make it easier to understand what it'd be improving.
