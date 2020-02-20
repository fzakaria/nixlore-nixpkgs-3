From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Twitch-Chat-Downloader: init with dependencies
Date: Thu, 20 Feb 2020 05:11:19 +0000
Message-ID: <71166.rc381760810@nixpkgs.nixlore.dev>
In-Reply-To: <71166.patch.97e110915eed@nixpkgs.nixlore.dev>
References: <71166@nixpkgs.nixlore.dev> <71166.patch.97e110915eed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71166#discussion_r381760810
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/twitch-chat-downloader/default.nix b/pkgs/tools/networking/twitch-chat-downloader/default.nix
> @@ -0,0 +1,37 @@
> +{ fetchFromGitHub
> +, lib
> +, python3Packages
> +}:
> +
> +python3Packages.buildPythonApplication rec {
> +  name = "Twitch-Chat-Downloader-${version}";

```suggestion
  pname = "Twitch-Chat-Downloader";
```
