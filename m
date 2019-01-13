From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-2.2 breaks the metrics job (eg. in trunk)
Date: Sun, 13 Jan 2019 08:44:29 +0000
Message-ID: <53858.c453812212@nixpkgs.nixlore.dev>
In-Reply-To: <53858@nixpkgs.nixlore.dev>
References: <53858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53858#issuecomment-453812212
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some of the aggregates used in the job aren't output directly by nix now, but I assume we want to sum these from the new output anyway to keep comparability.
