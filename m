From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pythonPackages.cadquery: init at 2.0RC0 & cq-editor: init at 0.1RC1
Date: Fri, 22 Nov 2019 11:12:32 +0000
Message-ID: <66254.rc349546174@nixpkgs.nixlore.dev>
In-Reply-To: <66254.patch.c027ec548816@nixpkgs.nixlore.dev>
References: <66254@nixpkgs.nixlore.dev> <66254.patch.c027ec548816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66254#discussion_r349546174
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tinydb/default.nix b/pkgs/development/python-modules/tinydb/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    pyyaml
> +  ];
> +
> +  meta = with lib; {
> +    description = "A lightweight document oriented database written in pure Python with no external dependencies";
> +    homepage = https://github.com/msiemens/tinydb;
> +    license = licenses.asl20;                                                                                                                                                                      
> +    maintainers = [ maintainers.marcus7070 ];

```suggestion
    maintainers = with maintainers; [ marcus7070 ];
```
