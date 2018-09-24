From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] uftrace: init at 0.9
Date: Mon, 24 Sep 2018 21:20:31 +0000
Message-ID: <47117.c424129164@nixpkgs.nixlore.dev>
In-Reply-To: <47117@nixpkgs.nixlore.dev>
References: <47117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47117#issuecomment-424129164
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build fails in a sandbox. Please fix it to build with sandboxing enabled. Looks like you may have to patch the configure script at least.

Hint: we have a nice utlity function `substituteInPlace` to make simple changes to source files, just search for uses in nixpkgs.
