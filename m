From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grepcidr: Init at 2.0
Date: Thu, 19 Apr 2018 06:38:00 +0000
Message-ID: <38685.rc182645755@nixpkgs.nixlore.dev>
In-Reply-To: <38685.patch.7b3e9cdeda77@nixpkgs.nixlore.dev>
References: <38685@nixpkgs.nixlore.dev> <38685.patch.7b3e9cdeda77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38685#discussion_r182645755
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/search/grepcidr/default.nix b/pkgs/applications/search/grepcidr/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +
> +  installFlags = [ "PREFIX=$(out)" ];
> +
> +  meta = with stdenv.lib; {
> +    description = "Filter IPv4 and IPv6 addresses matching CIDR patterns";
> +    homepage = http://www.pc-tools.net/unix/grepcidr/;
> +    license = licenses.gpl3;
> +    platforms = platforms.unix;

Did you test this on macOS?
