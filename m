From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: make libXcursor available at runtime for non-GTK builds
Date: Thu, 17 Jan 2019 02:13:23 +0000
Message-ID: <51609.c455016324@nixpkgs.nixlore.dev>
In-Reply-To: <51609@nixpkgs.nixlore.dev>
References: <51609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51609#issuecomment-455016324
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As an alternative I believe we could link Emacs with `libXcursor` directly so that the library is loaded when Emacs starts up.
