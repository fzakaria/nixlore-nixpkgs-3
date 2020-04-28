From: "aryairani" <aryairani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unison-ucm: 1.0.M1h-alpha -> 1.0.M1j-alpha
Date: Tue, 28 Apr 2020 16:54:21 +0000
Message-ID: <85940.rc416771847@nixpkgs.nixlore.dev>
In-Reply-To: <85940.rc414936162@nixpkgs.nixlore.dev>
References: <85940@nixpkgs.nixlore.dev> <85940.rc414936162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85940#discussion_r416771847
X-GitHub-Login: aryairani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/unison/default.nix b/pkgs/development/compilers/unison/default.nix
> @@ -4,18 +4,18 @@
> [...]
> -      sha256 = "0iivm5gmbk0fq0zr3lvck6p1c2i7i54l3rf70z677529w9irzchp";
> +      sha256 = "1pvdjmasgl22inbr8nlizsg8s5zagn8bzwhaxqmwafkpsskz0hsg";
>      }
>    else
>      fetchurl {
>        url = "https://github.com/unisonweb/unison/releases/download/release/${milestone_id}/unison-linux64.tar.gz";
> -      sha256 = "0fb84c1yn8pidflh7kq696j3v4blkvbk1fsqp36h30p7vv676yci";
> +      sha256 = "0ybs7y7p4wlhzl3vsn60wx9icf8pv09g2r6qcr2pyar76vd142sw";

I guess nix uses [its own alphabet](https://github.com/NixOS/nix/blob/629b9b0049363e091b76b7f60a8357d9f94733cc/src/libutil/hash.cc#L73), though I still can't seem to make the hash bits match up; but maybe it's enough to say that the appropriate hash comes from the nix tools (and not from elsewhere) and that's okay :)
