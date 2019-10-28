From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] file: add patch for CVE-2019-18218
Date: Mon, 28 Oct 2019 10:29:59 +0000
Message-ID: <72025.c546885483@nixpkgs.nixlore.dev>
In-Reply-To: <72025@nixpkgs.nixlore.dev>
References: <72025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72025#issuecomment-546885483
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The patch looks reasonable. I think we should go for Hydra to build all reverse deps -- it's unlikely that any developer will do that on their own machine.
