From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchcargo is non-deterministic
Date: Thu, 25 Aug 2016 22:38:16 +0000
Message-ID: <14125.c242566338@nixpkgs.nixlore.dev>
In-Reply-To: <14125@nixpkgs.nixlore.dev>
References: <14125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14125#issuecomment-242566338
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`exa` depends on a git repository in `Cargo.toml` which doesn't work with `fetchcargo`
