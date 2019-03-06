From: "borisbabic" <borisbabic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Terminator doesn't work
Date: Wed, 06 Mar 2019 15:40:37 +0000
Message-ID: <56934.c470155854@nixpkgs.nixlore.dev>
In-Reply-To: <56934@nixpkgs.nixlore.dev>
References: <56934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56934#issuecomment-470155854
X-GitHub-Login: borisbabic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding `gobject-introspection` to `propagatedBuildInputs` got it working for me.
