From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boehm-gc: fix cross build of dependent packages
Date: Mon, 21 Jan 2019 04:43:59 +0000
Message-ID: <54402.c455946852@nixpkgs.nixlore.dev>
In-Reply-To: <54402@nixpkgs.nixlore.dev>
References: <54402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54402#issuecomment-455946852
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got rid of the `dontStrip` commit because I realized it would case a mass rebuild. I'll add it in a different PR when I remove `libatomic_ops` from `buildInputs`.
