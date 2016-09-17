From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stage-2 init: move /run/keys mount to boot.specialFileSystems
Date: Sat, 17 Sep 2016 12:25:50 +0000
Message-ID: <18691.c247766673@nixpkgs.nixlore.dev>
In-Reply-To: <18691@nixpkgs.nixlore.dev>
References: <18691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18691#issuecomment-247766673
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You are completely right, good thing you've spotted that! I've always assumed that `ramfs` is just kind of deprecated `tmpfs`.
