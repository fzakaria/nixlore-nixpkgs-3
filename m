From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vogl: init at 2016-05-13
Date: Sun, 19 Mar 2017 19:43:59 +0000
Message-ID: <24002.rc106816289@nixpkgs.nixlore.dev>
In-Reply-To: <24002.patch.03ddb417c3f6@nixpkgs.nixlore.dev>
References: <24002@nixpkgs.nixlore.dev> <24002.patch.03ddb417c3f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24002#discussion_r106816289
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/vogl/default.nix b/pkgs/development/tools/vogl/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +  '';
> +  cmakeFlags = '' -DCMAKE_VERBOSE=On -DCMAKE_BUILD_TYPE=Release -DBUILD_X64=On'';
> +
> +  meta = with stdenv.lib; {
> +    description = "OpenGL capture / playback debugger.";
> +    homepage = https://github.com/ValveSoftware/vogl;
> +    license = licenses.bsd3;
> +    maintainers = maintainers.deepfire;

```
maintainers = [maintainers.deepfire];
```
