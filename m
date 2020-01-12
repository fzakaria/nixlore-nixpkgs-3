From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell: add comment to default-package-overrides in configuration-hackage2nix.yaml
Date: Sun, 12 Jan 2020 08:37:13 +0000
Message-ID: <76912.c573393896@nixpkgs.nixlore.dev>
In-Reply-To: <76912@nixpkgs.nixlore.dev>
References: <76912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76912#issuecomment-573393896
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe that we'll have to judge it case by case. Personally, I would add overrides to `default-package-overrides` if the change fixes many packages and breaks only few. :-)
