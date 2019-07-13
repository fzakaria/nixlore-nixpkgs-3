From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] selinux: 2.7 -> 2.8
Date: Sat, 13 Jul 2019 19:02:54 +0000
Message-ID: <56965.c511146179@nixpkgs.nixlore.dev>
In-Reply-To: <56965@nixpkgs.nixlore.dev>
References: <56965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56965#issuecomment-511146179
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse I don't know. It used to compile back in April. Since NixOS doesn't have a support for SELinux yet this shouldn't break anything at runtime, in theory.

@GrahamcOfBorg build checkpolicy libsemanage libselinux libsepol policycoreutils semodule-utils
