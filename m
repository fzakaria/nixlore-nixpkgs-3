From: "luc65r" <luc65r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tartube: 2.0.016 -> 2.1.0
Date: Fri, 08 May 2020 14:59:44 +0000
Message-ID: <87269.c625857206@nixpkgs.nixlore.dev>
In-Reply-To: <87269@nixpkgs.nixlore.dev>
References: <87269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87269#issuecomment-625857206
X-GitHub-Login: luc65r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Even though there is `gobject-introspection` in `nativeBuildInputs` and `pygobject3` in `propagatedBuildInputs`, it can't find `gi` when it runs setup.py.
It launches and can download videos.
