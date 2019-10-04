From: "vladmaraev" <vladmaraev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pytorch: 1.0.0 -> 1.2.0
Date: Fri, 04 Oct 2019 21:12:08 +0000
Message-ID: <65041.c538561529@nixpkgs.nixlore.dev>
In-Reply-To: <65041@nixpkgs.nixlore.dev>
References: <65041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65041#issuecomment-538561529
X-GitHub-Login: vladmaraev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> can you try to build with `platforms = with lib.platforms; linux ++ lib.optionals (!cudaSupport) darwin;`? 

yes, it works.
