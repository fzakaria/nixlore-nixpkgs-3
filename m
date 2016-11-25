From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Emacs macport version fix
Date: Fri, 25 Nov 2016 23:53:27 +0000
Message-ID: <20706.c263033384@nixpkgs.nixlore.dev>
In-Reply-To: <20706@nixpkgs.nixlore.dev>
References: <20706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20706#issuecomment-263033384
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unless I'm misreading, `-DMAC_OS_X_VERSION_MAX_ALLOWED=1090` is still there despite what the log message says.

That said, the change does get past the referenced error.
