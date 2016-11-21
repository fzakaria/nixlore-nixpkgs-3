From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnupg21: 2.1.15 -> 2.1.16
Date: Mon, 21 Nov 2016 17:17:24 +0000
Message-ID: <20538.c262004153@nixpkgs.nixlore.dev>
In-Reply-To: <20538@nixpkgs.nixlore.dev>
References: <20538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20538#issuecomment-262004153
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This has broken the build on Darwin, btw.  It may simply need `-lintl` now.  Will test shortly.
