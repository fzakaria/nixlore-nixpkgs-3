From: "madjar" <madjar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix cargo sha
Date: Tue, 21 Jul 2015 20:17:54 +0000
Message-ID: <8862.c123465990@nixpkgs.nixlore.dev>
In-Reply-To: <8862@nixpkgs.nixlore.dev>
References: <8862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8862#issuecomment-123465990
X-GitHub-Login: madjar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was package a long time ago, before cargo even had a its 0.1.0 release, so git was pretty much the only way to have a version. Since it now has stable releases, that's not needed anymore. We could even use the github tarball with the same effect.
