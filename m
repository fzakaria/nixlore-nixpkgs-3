From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: Remove uses of builtins.toPath.
Date: Mon, 28 May 2018 12:42:04 +0000
Message-ID: <40937.c392517076@nixpkgs.nixlore.dev>
In-Reply-To: <40937@nixpkgs.nixlore.dev>
References: <40937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40937#issuecomment-392517076
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removing `toPath` is undesirable because users would lose the ability to build old Nixpkgs versions.
