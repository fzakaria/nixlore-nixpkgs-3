From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_home-assistant:_0.109.6_=E2=86=92_0.110.1?=
Date: Thu, 21 May 2020 16:09:28 +0000
Message-ID: <88461.rc428756505@nixpkgs.nixlore.dev>
In-Reply-To: <88461.patch.2ed6a2651d72@nixpkgs.nixlore.dev>
References: <88461@nixpkgs.nixlore.dev> <88461.patch.2ed6a2651d72@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88461#discussion_r428756505
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/frontend.nix b/pkgs/servers/home-assistant/frontend.nix
> @@ -4,11 +4,11 @@ buildPythonPackage rec {
> [...]
>    pname = "home-assistant-frontend";
> -  version = "20200505.0";
> +  version = "20200519.1";
>  
>    src = fetchPypi {
>      inherit pname version;
> -    sha256 = "0h19ddgnws5l49fwr4b0j99j4xkhpxkwdsmq71q36akd4s5lj0ll";
> +    sha256 = "149v56q5anzdfxf0dw1h39vdmcigx732a7abqjfb0xny5484iq8w";

```suggestion
    sha256 = "0ygs3v1in3mcpnfhrqk44xsl710hrm6k5zsjnaskqicfx4hj4hr2";
```
