From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] C14 : init
Date: Fri, 30 Sep 2016 23:18:12 +0000
Message-ID: <18845.rc81433283@nixpkgs.nixlore.dev>
In-Reply-To: <18845.patch.b96b5adbd3c3@nixpkgs.nixlore.dev>
References: <18845@nixpkgs.nixlore.dev> <18845.patch.b96b5adbd3c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18845#discussion_r81433283
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/c14/default.nix b/pkgs/applications/networking/c14/default.nix
> @@ -20,6 +20,5 @@ buildGoPackage rec {
>      description = "C14 is designed for data archiving & long-term backups.";
>      homepage = "https://www.online.net/en/c14";
>      license = licenses.mit;
> -    maintainers = with maintainers; [ 41px ];

Is there a reason, you stepped back from maintenance?
