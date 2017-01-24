From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ansible2: 2.2.0.0 -> 2.2.1.0
Date: Tue, 24 Jan 2017 08:58:53 +0000
Message-ID: <22056.rc97499252@nixpkgs.nixlore.dev>
In-Reply-To: <22056.rc97347410@nixpkgs.nixlore.dev>
References: <22056@nixpkgs.nixlore.dev> <22056.rc97347410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22056#discussion_r97499252
X-GitHub-Login: peterhoeg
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

I don't know of anything official from RedHat, but they specifically mentioned only releasing fixes for the 2.1 and 2.2 versions hence I'm assuming those are the only properly supported versions.

As for changing the default - that would only be in unstable, correct?
