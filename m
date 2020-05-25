From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/hidpi: Reasonable defaults for high-density displays
Date: Mon, 25 May 2020 08:25:54 +0000
Message-ID: <88669.rc429802235@nixpkgs.nixlore.dev>
In-Reply-To: <88669.patch.b6a1dc51d0bd@nixpkgs.nixlore.dev>
References: <88669@nixpkgs.nixlore.dev> <88669.patch.b6a1dc51d0bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88669#discussion_r429802235
X-GitHub-Login: Mic92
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

Should we just detect larger tty's in the installer and scale up automatically during boot?
