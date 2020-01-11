From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] csv2odf: init at 2.09
Date: Sat, 11 Jan 2020 21:41:49 +0000
Message-ID: <77471.rc365543624@nixpkgs.nixlore.dev>
In-Reply-To: <77471.patch.501eebb07ddb@nixpkgs.nixlore.dev>
References: <77471@nixpkgs.nixlore.dev> <77471.patch.501eebb07ddb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77471#discussion_r365543624
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/csv2odf/default.nix b/pkgs/applications/office/csv2odf/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +      creating reports from databases and other data sources that produce csv files.
> +      csv2odf can be combined with cron and shell scripts to automatically generate
> +      business reports.
> +      
> +      The output format (fonts, number formatting, etc.) is controlled by a
> +      template file that you can design in your office application of choice.
> +    '';
> +    license = stdenv.lib.licenses.gpl3;

with other `with` suggestion
```suggestion
    license = licenses.gpl3;
```
