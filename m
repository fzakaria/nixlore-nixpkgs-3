From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avldrums-lv2: init at 0.3.0
Date: Wed, 31 Oct 2018 17:38:49 +0000
Message-ID: <48896.c434780924@nixpkgs.nixlore.dev>
In-Reply-To: <48896@nixpkgs.nixlore.dev>
References: <48896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48896#issuecomment-434780924
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like aarch64 is not supported (see intel-specific compiler flags), please exclude it from platforms.
