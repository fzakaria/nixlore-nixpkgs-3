From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update the release documentation
Date: Thu, 16 Apr 2020 12:28:57 +0000
Message-ID: <85370.rc409516050@nixpkgs.nixlore.dev>
In-Reply-To: <85370@nixpkgs.nixlore.dev>
References: <85370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85370#discussion_r409516050
X-GitHub-Login: arianvp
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

Also; please add this change's description to the commit as well.  Now the commit only talks about doc improvements but there's also a functional change.   (Or just leave it out? im not sure)
