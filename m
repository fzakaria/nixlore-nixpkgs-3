From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix disnix related sources that were referencing dead hydra tarball
Date: Sun, 30 Mar 2014 21:14:05 +0000
Message-ID: <2078.c39039914@nixpkgs.nixlore.dev>
In-Reply-To: <2078@nixpkgs.nixlore.dev>
References: <2078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2078#issuecomment-39039914
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, they're garbage-collected fairly quickly. But builds can be marked as "keep" to prevent that.
