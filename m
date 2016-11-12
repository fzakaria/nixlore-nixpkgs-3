From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] xcbuild: add wrapper
Date: Sat, 12 Nov 2016 22:55:18 +0000
Message-ID: <16540.rc87701978@nixpkgs.nixlore.dev>
In-Reply-To: <16540.patch.fc1f6f55ea6c@nixpkgs.nixlore.dev>
References: <16540@nixpkgs.nixlore.dev> <16540.patch.fc1f6f55ea6c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16540#discussion_r87701978
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/xcbuild/platform.nix b/pkgs/development/tools/xcbuild/platform.nix
> @@ -0,0 +1,152 @@
> [...]
> +    ProjectName = "OSXPlatformSupport";
> +  };
> +
> +  # These files are all based off of Xcode spec fies found in
> +  # /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/Library/Xcode/Speciications/.
> +
> +  # Based off of the MacOSX Architectures.xcpsec file. All i386 stuff
> +  # is removed because NixPkgs only supports darwin-x86_64.

👍
