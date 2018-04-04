From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3b: fix build inputs and library/binary paths
Date: Wed, 04 Apr 2018 18:35:34 +0000
Message-ID: <38437.c378701586@nixpkgs.nixlore.dev>
In-Reply-To: <38437@nixpkgs.nixlore.dev>
References: <38437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38437#issuecomment-378701586
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Made the following fixes:

- cdparanoia into library path
- flac into bin path
- propagated build inputs to build inputs

At least the original issue is fixed. It's possible that there are some other packages that should be still added to library or binary path but don't know about those.
