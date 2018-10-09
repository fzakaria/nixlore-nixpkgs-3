From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpplint: init at 1.3.0
Date: Tue, 09 Oct 2018 13:43:15 +0000
Message-ID: <47836.rc223705561@nixpkgs.nixlore.dev>
In-Reply-To: <47836.patch.964214b10700@nixpkgs.nixlore.dev>
References: <47836@nixpkgs.nixlore.dev> <47836.patch.964214b10700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47836#discussion_r223705561
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/cpplint/default.nix b/pkgs/development/tools/analysis/cpplint/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    ./cpplint_unittest.py
> +  '';
> +
> +  meta = with lib; {
> +    homepage = https://github.com/cpplint/cpplint;
> +    description = "Static code checker for C++";
> +    maintainers = [ maintainers.bhipple ];
> +    license = [ licenses.free ];

Is this license correct?
