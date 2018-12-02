From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nm-applet: add nm-applet program
Date: Sun, 02 Dec 2018 11:25:23 +0000
Message-ID: <51379.rc238094501@nixpkgs.nixlore.dev>
In-Reply-To: <51379.patch.b3662053b3b0@nixpkgs.nixlore.dev>
References: <51379@nixpkgs.nixlore.dev> <51379.patch.b3662053b3b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51379#discussion_r238094501
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/nm-applet.nix b/nixos/modules/programs/nm-applet.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +  ###### interface
> +
> +  options = {
> +
> +    programs.nm-applet = {
> +
> +      enable = mkOption {

nitpick:

```
enable = mkEnableOption "nm-applet":
```
