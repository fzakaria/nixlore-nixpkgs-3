From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Port elk initdb kafka
Date: Thu, 09 Jan 2020 16:36:52 +0000
Message-ID: <77303.c572643473@nixpkgs.nixlore.dev>
In-Reply-To: <77303@nixpkgs.nixlore.dev>
References: <77303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77303#issuecomment-572643473
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`initdb` is missing from `all-tests.nix`. Also, it might make sense to just include this with the other postgresql tests.
