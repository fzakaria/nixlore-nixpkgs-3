From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boehm-gc: fix cross build of dependent packages
Date: Sun, 03 Feb 2019 20:27:40 +0000
Message-ID: <54402.c460085280@nixpkgs.nixlore.dev>
In-Reply-To: <54402@nixpkgs.nixlore.dev>
References: <54402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54402#issuecomment-460085280
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, C11 atomics are already being used in native builds.
