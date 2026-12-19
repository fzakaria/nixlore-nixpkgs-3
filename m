From: "unclechu" <unclechu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] psi-plus: remove unused libgcrypt
Date: Sat, 19 Dec 2026 13:34:03 +0000
Message-ID: <604647.c7868018804@nixpkgs.nixlore.dev>
In-Reply-To: <604647@nixpkgs.nixlore.dev>
References: <604647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604647#issuecomment-7868018804
X-GitHub-Login: unclechu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219133403.EOnuJEFMyvnKzjti2Tw0mxQLp02sDec1Dna5cBb6CVI@z>

Gotta check first if it’s really unused or actually an optional dependency-based feature. Psi+ supports different kinds of e2ee through extensions, so it can be part of it.
