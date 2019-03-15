From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pango: make x11 optional, disabled on darwin
Date: Fri, 15 Mar 2019 19:10:37 +0000
Message-ID: <57685.c473408851@nixpkgs.nixlore.dev>
In-Reply-To: <57685@nixpkgs.nixlore.dev>
References: <57685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57685#issuecomment-473408851
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not completely sure if not having X11 support is a good macOS default — and in any case this changes dependency order, which implies a rebuild even on Linux, so it should be retargeted to `staging`
