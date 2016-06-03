From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dart: 0.4 -> 1.16.1
Date: Fri, 03 Jun 2016 09:43:00 +0000
Message-ID: <15947.c223536527@nixpkgs.nixlore.dev>
In-Reply-To: <15947@nixpkgs.nixlore.dev>
References: <15947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15947#issuecomment-223536527
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry - you have to add `unzip` to `buildInputs` or better `nativeBuildInputs`. Unpacking should then happen without explicitly setting `unpackPhase`. Thanks to [unzip/setup-hook.sh](https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/archivers/unzip/setup-hook.sh)
