From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Bump Agda version to 2.3.2.2
Date: Sat, 03 May 2014 22:32:59 +0000
Message-ID: <2475.c42118247@nixpkgs.nixlore.dev>
In-Reply-To: <2475@nixpkgs.nixlore.dev>
References: <2475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2475#issuecomment-42118247
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, merging this PR as-is doesn't make sense because it just won't build. We'll have to replace Agda-executable with the Agda package in the pkgs/development/compiler/agda hierarchy.
