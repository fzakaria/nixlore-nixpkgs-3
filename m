From: "safareli" <safareli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: can't run flyway withouut jarDirs option
Date: Tue, 16 Apr 2019 08:21:36 +0000
Message-ID: <59687.c483561096@nixpkgs.nixlore.dev>
In-Reply-To: <59687@nixpkgs.nixlore.dev>
References: <59687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59687#issuecomment-483561096
X-GitHub-Login: safareli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My suspicion is to add `--add-flags "-jarDirs=$out/share/flyway/jars" \` here https://github.com/NixOS/nixpkgs/blob/42a3276/pkgs/development/tools/flyway/default.nix#L20
I have just started using it and not sure how to test it yet
