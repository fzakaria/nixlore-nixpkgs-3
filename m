From: "jabranham" <jabranham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] R: update CRAN package set
Date: Thu, 13 Dec 2018 14:48:06 +0000
Message-ID: <51916.c446994195@nixpkgs.nixlore.dev>
In-Reply-To: <51916@nixpkgs.nixlore.dev>
References: <51916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51916#issuecomment-446994195
X-GitHub-Login: jabranham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like hydra finished. Do I need to investigate those three failures more closely?

Also, since hydra is building the packages anyway, is there a way we can enable substitutions for R packages so users don't have to rebuild from source? If storage space is a concern, we could just do it for a small whitelist. Some popular packages (Rcpp, dplyr, etc) take a decent amount of time to build locally, especially on older laptops.
