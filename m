From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] webmacs: init at version 0.8
Date: Thu, 19 Sep 2019 13:39:56 +0000
Message-ID: <69088.rc326179445@nixpkgs.nixlore.dev>
In-Reply-To: <69088.patch.bcecdd5822c3@nixpkgs.nixlore.dev>
References: <69088@nixpkgs.nixlore.dev> <69088.patch.bcecdd5822c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69088#discussion_r326179445
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/webmacs/default.nix b/pkgs/applications/networking/browsers/webmacs/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +      features) of conkeror.
> +
> +      Based on QtWebEngine and Python 3. Fully customizable in Python.
> +    '';
> +    homepage = https://webmacs.readthedocs.io/en/latest/;
> +    changelog = https://github.com/parkouss/webmacs/blob/master/CHANGELOG.md;
> +    license = licenses.gpl3;
> +    maintainers = [ jacg ];

```suggestion
    maintainers = with maintainers; [ jacg ];
```
