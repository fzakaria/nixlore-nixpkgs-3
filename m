From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos docs: syntax highlight
Date: Thu, 05 Apr 2018 12:00:33 +0000
Message-ID: <38461.rc179438217@nixpkgs.nixlore.dev>
In-Reply-To: <38461.patch.8f33464ca7a6@nixpkgs.nixlore.dev>
References: <38461@nixpkgs.nixlore.dev> <38461.patch.8f33464ca7a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38461#discussion_r179438217
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/style.css b/doc/style.css
> @@ -248,6 +248,23 @@ table
>      box-shadow: 0.4em 0.4em 0.5em #e0e0e0;
>  }
>  
> +table.simplelist

This was added to the nixos CSS, and probably should have been applied to both.
