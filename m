From: "haraldh" <haraldh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glibc.static breaks gcc
Date: Tue, 11 Nov 2025 12:36:17 +0000
Message-ID: <59267.c3516694783@nixpkgs.nixlore.dev>
In-Reply-To: <59267@nixpkgs.nixlore.dev>
References: <59267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59267#issuecomment-3516694783
X-GitHub-Login: haraldh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just encountered the ordering problem in one of my projects... still there with current unstable.
To clarify, I had to add `glibc` additionally to `glibc.static` in buildInputs
