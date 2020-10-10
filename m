From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/hidpi: Reasonable defaults for high-density displays
Date: Sat, 10 Oct 2020 00:31:01 +0000
Message-ID: <88669.rc502721546@nixpkgs.nixlore.dev>
In-Reply-To: <88669.rc429802235@nixpkgs.nixlore.dev>
References: <88669@nixpkgs.nixlore.dev> <88669.rc429802235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88669#discussion_r502721546
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/installation/installing.xml b/nixos/doc/manual/installation/installing.xml
> @@ -42,7 +42,7 @@
>    </para>
> 
>    <para>
> -   If the text is too small to be legible, try <command>setfont ter-132n</command>
> +   If the text is too small to be legible, try <command>setfont ter-v32n</command>

Is there an existing issue/PR for making nixos-minimal iso autodetect hidpi and choose a larger font?
