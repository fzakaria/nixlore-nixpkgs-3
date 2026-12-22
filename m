From: "johnthacker" <johnthacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: libgcrypt removal
Date: Tue, 22 Dec 2026 12:45:04 +0000
Message-ID: <573961.c7951369327@nixpkgs.nixlore.dev>
In-Reply-To: <573961@nixpkgs.nixlore.dev>
References: <573961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/573961#issuecomment-7951369327
X-GitHub-Login: johnthacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We possibly could switch to using a another low level library like nettle, although IIRC there are a few functions that are implemented in libgcrypt that libnettle itself doesn't have. We might be able to replace it with a combination of nettle and leancrypto, but it's a decent sized refactoring.
