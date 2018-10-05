From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghostscript: 9.24 -> 9.25
Date: Fri, 05 Oct 2018 22:53:35 +0000
Message-ID: <47934.c427519341@nixpkgs.nixlore.dev>
In-Reply-To: <47934@nixpkgs.nixlore.dev>
References: <47934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47934#issuecomment-427519341
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@flokli oops, when backporting I realized that I missed something: you didn't update the sha512 (maybe that's why the docs are still in the 9.24 folder). Please have a look.
