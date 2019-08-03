From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgpiod: unstable-2018-10-07 -> 1.4
Date: Sat, 03 Aug 2019 18:43:58 +0000
Message-ID: <65862.r270469313@nixpkgs.nixlore.dev>
In-Reply-To: <65862@nixpkgs.nixlore.dev>
References: <65862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65862#pullrequestreview-270469313
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

In `configureFlags` can you set `prefix=$(out)` to be `prefix=${placeholder ''out''}`?
