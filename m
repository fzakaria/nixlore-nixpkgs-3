From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ledger-autosync: init at 1.0.0
Date: Thu, 03 Jan 2019 03:40:29 +0000
Message-ID: <53261.rc244908057@nixpkgs.nixlore.dev>
In-Reply-To: <53261.patch.92713b448ffb@nixpkgs.nixlore.dev>
References: <53261@nixpkgs.nixlore.dev> <53261.patch.92713b448ffb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53261#discussion_r244908057
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/ledger-autosync/default.nix b/pkgs/applications/office/ledger-autosync/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +     keyring lxml mock nose ofxclient ofxhome ofxparse pbr pycparser secretstorage six ];
> +
> +  doCheck = false; # Checks require ledger as a python package
> +
> +  meta = {
> +    homepage = https://github.com/egh/ledger-autosync;
> +    description = "OFX/CSV autosync for ledger and hledger";
> +    license = stdenv.lib.licenses.gpl3;

```suggestion
    license = licenses.gpl3;
```
