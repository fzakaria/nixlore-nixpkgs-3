From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] patchelf: fix golang support
Date: Thu, 28 Mar 2019 18:22:14 +0000
Message-ID: <57656.c477715943@nixpkgs.nixlore.dev>
In-Reply-To: <57656@nixpkgs.nixlore.dev>
References: <57656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57656#issuecomment-477715943
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Infinisil `patchelf` is now capable of patching (some?) binaries it couldn't patch before. For one, this is the patch that helped me with running a binary for functional tests built for kubevirt project. (The binary is built inside a fedora docker container and linked to fedora library paths.)

The upstream bug is: https://github.com/NixOS/patchelf/issues/66
