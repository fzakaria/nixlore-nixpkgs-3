From: "skykasko" <skykasko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdePackages.qtutilities: fix patch hash
Date: Fri, 18 Dec 2026 02:43:23 +0000
Message-ID: <603194.c7828356657@nixpkgs.nixlore.dev>
In-Reply-To: <603194@nixpkgs.nixlore.dev>
References: <603194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603194#issuecomment-7828356657
X-GitHub-Login: skykasko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can this be backported to `release-26.11`? PR https://github.com/NixOS/nixpkgs/pull/601889 that introduced issue https://github.com/NixOS/nixpkgs/issues/603171 was already backported in https://github.com/NixOS/nixpkgs/pull/602766, so the issue is affecting the stable `nixos-26.11` branch. (I apologize if adding a comment about this is redundant; I'm new.)
