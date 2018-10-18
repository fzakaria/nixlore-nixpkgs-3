From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] eternal-terminal: 4.1.2 -> 5.1.6.
Date: Thu, 18 Oct 2018 04:36:06 +0000
Message-ID: <48648.c430872427@nixpkgs.nixlore.dev>
In-Reply-To: <48648@nixpkgs.nixlore.dev>
References: <48648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48648#issuecomment-430872427
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While at it, could you add `ninja` to `nativeBuildInputs` and remove `enableParallelBuilding`? The former will make the build log slightly cleaner and possibly faster builds, the latter is already implied by `cmake`.
