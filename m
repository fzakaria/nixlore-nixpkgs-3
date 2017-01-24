From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ansible2: 2.2.0.0 -> 2.2.1.0
Date: Tue, 24 Jan 2017 08:49:46 +0000
Message-ID: <22056.rc97497923@nixpkgs.nixlore.dev>
In-Reply-To: <22056.rc97347410@nixpkgs.nixlore.dev>
References: <22056@nixpkgs.nixlore.dev> <22056.rc97347410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22056#discussion_r97497923
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/ansible/default.nix b/pkgs/tools/admin/ansible/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +  };
> +
> +  ansible2_2 = generic {
> +    version = "2.2.1.0";
> +    sha256  = "0gz9i30pdmkchi936ijy873k8di6fmf3v5rv551hxyf0hjkjx8b3";
> +  };
> +
> +  ansible  = ansible1;

If you do so please add it to the 17.03 release notes
