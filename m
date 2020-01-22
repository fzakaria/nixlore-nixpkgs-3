From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tsduck: init at 3.19-1520
Date: Wed, 22 Jan 2020 10:37:28 +0000
Message-ID: <78131.rc369484217@nixpkgs.nixlore.dev>
In-Reply-To: <78131.patch.fc36de4a3dab@nixpkgs.nixlore.dev>
References: <78131@nixpkgs.nixlore.dev> <78131.patch.fc36de4a3dab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78131#discussion_r369484217
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/video/tsduck/default.nix b/pkgs/tools/video/tsduck/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +    done
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "An extensible toolkit for MPEG/DVB transport streams";
> +    homepage = "https://tsduck.io/";
> +    license = with licenses; [ bsd2 ];
> +    maintainers = with maintainers; [ das_j ];

Forgot to add yourself here and in the other package?
