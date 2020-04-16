From: "immae" <immae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update the release documentation
Date: Thu, 16 Apr 2020 13:01:25 +0000
Message-ID: <85370.rc409536702@nixpkgs.nixlore.dev>
In-Reply-To: <85370.rc409516050@nixpkgs.nixlore.dev>
References: <85370@nixpkgs.nixlore.dev> <85370.rc409516050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85370#discussion_r409536702
X-GitHub-Login: immae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/acme.nix b/nixos/modules/security/acme.nix
> @@ -324,8 +324,8 @@ in
>                            cd ${apath}
>  
>                            # Test that existing cert is older than new cert
> -                          KEY=${spath}/certificates/${keyName}.key
> -                          if [ -e $KEY -a $KEY -nt key.pem ]; then

(done)
