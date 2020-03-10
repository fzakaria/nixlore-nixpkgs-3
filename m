From: "eraserhd" <eraserhd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elvish: 0.12 -> 0.13
Date: Tue, 10 Mar 2020 19:01:53 +0000
Message-ID: <82212.c597258610@nixpkgs.nixlore.dev>
In-Reply-To: <82212@nixpkgs.nixlore.dev>
References: <82212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82212#issuecomment-597258610
X-GitHub-Login: eraserhd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changed to use `buildGoModule`.  It works either way with 0.13, but on HEAD with my local overlay, buildGoModule seems to be necessary.
