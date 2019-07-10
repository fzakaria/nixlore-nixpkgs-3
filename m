From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] midisheetmusic: always bring timidity dependency
Date: Wed, 10 Jul 2019 10:45:56 +0000
Message-ID: <63024.c510010923@nixpkgs.nixlore.dev>
In-Reply-To: <63024@nixpkgs.nixlore.dev>
References: <63024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63024#issuecomment-510010923
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build propagation is not for ensuring a dependency is available during run-time. If you need it during run-time, a reference needs to exist. This can exist because your project is build against it, or because you explicitly include it in a file such as a wrapper.
