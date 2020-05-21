From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_home-assistant:_0.109.6_=E2=86=92_0.110.1?=
Date: Thu, 21 May 2020 16:09:06 +0000
Message-ID: <88461.rc428756307@nixpkgs.nixlore.dev>
In-Reply-To: <88461.patch.2ed6a2651d72@nixpkgs.nixlore.dev>
References: <88461@nixpkgs.nixlore.dev> <88461.patch.2ed6a2651d72@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88461#discussion_r428756307
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/frontend.nix b/pkgs/servers/home-assistant/frontend.nix
> @@ -4,11 +4,11 @@ buildPythonPackage rec {
>    # the frontend version corresponding to a specific home-assistant version can be found here
>    # https://github.com/home-assistant/home-assistant/blob/master/homeassistant/components/frontend/manifest.json
>    pname = "home-assistant-frontend";
> -  version = "20200505.0";
> +  version = "20200519.1";

```suggestion
  version = "20200519.2";
```
