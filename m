From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update nexus
Date: Thu, 31 Aug 2017 19:56:28 +0000
Message-ID: <28797.rc136433207@nixpkgs.nixlore.dev>
In-Reply-To: <28797.patch.044321b58049@nixpkgs.nixlore.dev>
References: <28797@nixpkgs.nixlore.dev> <28797.patch.044321b58049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28797#discussion_r136433207
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/repository-managers/nexus/default.nix b/pkgs/development/tools/repository-managers/nexus/default.nix
> @@ -1,29 +1,48 @@
> [...]
>  
>    meta = with stdenv.lib; {
>      description = "Repository manager for binary software components";
>      homepage = http://www.sonatype.org/nexus;
>      license = licenses.epl10;
>      platforms = platforms.all;
> -    maintainers = [ maintainers.aespinosa ];
> +    maintainers = [ maintainers.aespinosa maintainers.ironpinguin ];

`with maintainers; [ aespinosa ironpinguin ];` makes it easier to read/type when adding further maintainers :)
