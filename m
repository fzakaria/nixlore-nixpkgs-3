From: "k0ral" <k0ral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sshfsFuse: 2.5 -> 2.7
Date: Sun, 06 Mar 2016 17:48:28 +0000
Message-ID: <13446.c192945140@nixpkgs.nixlore.dev>
In-Reply-To: <13446@nixpkgs.nixlore.dev>
References: <13446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13446#issuecomment-192945140
X-GitHub-Login: k0ral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Factored out a `version` attribute as suggested.
Unless I'm mistaken, `fetchFromGitHub` actually downloads a release tarball at `https://github.com/${owner}/${repo}/archive/${rev}.tar.gz`.
