From: "dbrock" <dbrock@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ethrun: init at 0.1.0
Date: Fri, 21 Apr 2017 05:17:26 +0000
Message-ID: <24819.c296070160@nixpkgs.nixlore.dev>
In-Reply-To: <24819@nixpkgs.nixlore.dev>
References: <24819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24819#issuecomment-296070160
X-GitHub-Login: dbrock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like this wasn't deterministic after all. @mbrock has been working on trying to fix it but he seems to have run into some pretty deep hair-pulling problems relating to the Nix&ndash;Rust-industrial complex.
