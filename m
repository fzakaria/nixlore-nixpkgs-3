From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GlusterFS python tools all have import errors
Date: Mon, 08 May 2017 19:42:11 +0000
Message-ID: <25620.c299969755@nixpkgs.nixlore.dev>
In-Reply-To: <25620@nixpkgs.nixlore.dev>
References: <25620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25620#issuecomment-299969755
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The nixpkgs manual and https://github.com/NixOS/nixpkgs/commit/e760c7bd6a76ed27d156d7df3d493af2a9558f11 suggest that a helper like `buildPythonApplication` can automatically `makeWrapper` all python scripts

But that doesn't seem to be the right thing for GlusterFS as it is mainly a C application.
