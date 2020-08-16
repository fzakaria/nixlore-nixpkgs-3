From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/doc: documentation angle bracket syntax
Date: Sun, 16 Aug 2020 11:09:11 +0000
Message-ID: <63033.rc471099199@nixpkgs.nixlore.dev>
In-Reply-To: <63033.patch.760c02df52d8@nixpkgs.nixlore.dev>
References: <63033@nixpkgs.nixlore.dev> <63033.patch.760c02df52d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63033#discussion_r471099199
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/configuration/summary.xml b/nixos/doc/manual/configuration/summary.xml
> @@ -215,6 +215,17 @@ xlink:href="http://nixos.org/nix/manual/#chap-writing-nix-expressions">Nix
>       </entry>
>       <entry>Apply a function to every element of a list (evaluates to <literal>[ 2 4 6 ]</literal>)</entry>
>      </row>
> +    <row>

Also this should probably go to basic values group, not the builtin functions.
