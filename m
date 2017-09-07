From: "timor" <timor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slic3r: fix build with gcc6
Date: Thu, 07 Sep 2017 21:31:56 +0000
Message-ID: <28996.c327933040@nixpkgs.nixlore.dev>
In-Reply-To: <28996@nixpkgs.nixlore.dev>
References: <28996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28996#issuecomment-327933040
X-GitHub-Login: timor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The linking error occurs because the build process uses `ld` for the linking step, while it should be `g++`
