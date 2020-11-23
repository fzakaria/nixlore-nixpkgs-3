From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] intel-gpa: init at 20.1.1585397060
Date: Mon, 23 Nov 2020 10:09:22 +0000
Message-ID: <88851.rc528591172@nixpkgs.nixlore.dev>
In-Reply-To: <88851.patch.94a743d3e0ea@nixpkgs.nixlore.dev>
References: <88851@nixpkgs.nixlore.dev> <88851.patch.94a743d3e0ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88851#discussion_r528591172
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/intel-gpa/default.nix b/pkgs/development/tools/intel-gpa/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +    done
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Intel Graphics Performance Analyzers";
> +    homepage = "https://software.intel.com/content/www/us/en/develop/tools/graphics-performance-analyzers.html";
> +    license = licenses.unfree;
> +    maintainers = [maintainers.ralith];

```suggestion
    maintainers = with maintainers; [ ralith ];
```
