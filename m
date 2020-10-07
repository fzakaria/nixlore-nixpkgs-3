From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssl: split the (mostly empty) runtime dependencies of static builds into a separate output
Date: Wed, 07 Oct 2020 15:18:59 +0000
Message-ID: <87879.c705007807@nixpkgs.nixlore.dev>
In-Reply-To: <87879@nixpkgs.nixlore.dev>
References: <87879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87879#issuecomment-705007807
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This isn't a no-op for non-static builds, because of the changes in `postInstall` and `postFixup`.

It's probably still not a bad idea, though.
