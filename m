From: "falsifian" <falsifian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unarj probably vulnerable to buffer overflows, directory traversal
Date: Mon, 04 Apr 2016 03:57:02 +0000
Message-ID: <7332.c205124173@nixpkgs.nixlore.dev>
In-Reply-To: <7332@nixpkgs.nixlore.dev>
References: <7332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7332#issuecomment-205124173
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From the file list at http://www.ibiblio.org/pub/Linux/utils/compress/, it hasn't been updated since 2002, so it's probably vulnerable.

If nothing is available upstream, we should remove it from nixpkgs in my opinion.
