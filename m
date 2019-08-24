From: "disassembler" <disassembler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.robotframework-databaselibrary: init at 1.2.4
Date: Sat, 24 Aug 2019 04:05:32 +0000
Message-ID: <67339.rc317343862@nixpkgs.nixlore.dev>
In-Reply-To: <67339.rc317330261@nixpkgs.nixlore.dev>
References: <67339@nixpkgs.nixlore.dev> <67339.rc317330261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67339#discussion_r317343862
X-GitHub-Login: disassembler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/robotframework-databaselibrary/default.nix b/pkgs/development/python-modules/robotframework-databaselibrary/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +  # unit tests are impure
> +  doCheck = false;
> +
> +  propagatedBuildInputs = [ robotframework ];
> +
> +  meta = with stdenv.lib; {
> +    description = "Database Library contains utilities meant for Robot Framework";

I agree. I'm hesitant to add packages that no one wants to maintain. But if you're willing to be a maintainer for this, I approve.
