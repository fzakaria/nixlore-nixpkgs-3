From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox doesn't build (store corruption?)
Date: Tue, 01 May 2018 06:28:07 +0000
Message-ID: <39730.c385608799@nixpkgs.nixlore.dev>
In-Reply-To: <39730@nixpkgs.nixlore.dev>
References: <39730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39730#issuecomment-385608799
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did you try checking the store for corruption? `nix verify --all --no-trust`
