From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libvmi: fix libxenctrl dynamic loading
Date: Tue, 04 Sep 2018 09:00:21 +0000
Message-ID: <45865.c418293788@nixpkgs.nixlore.dev>
In-Reply-To: <45865@nixpkgs.nixlore.dev>
References: <45865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45865#issuecomment-418293788
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(btw, the patchelf parameter --set-rpath actually sets RUNPATH, it's a slightly misleading historic name.)
