From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rapid-photo-downloader / rawkit: fails to build
Date: Mon, 04 Mar 2019 15:54:25 +0000
Message-ID: <56815.c469304263@nixpkgs.nixlore.dev>
In-Reply-To: <56815@nixpkgs.nixlore.dev>
References: <56815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56815#issuecomment-469304263
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Btw, Python dependencies should be put into `propagatedBuildInputs`.
