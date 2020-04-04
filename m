From: "puzzlewolf" <puzzlewolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] disk-filltest: init at 0.8.1
Date: Sat, 04 Apr 2020 11:25:49 +0000
Message-ID: <82242.rc403459079@nixpkgs.nixlore.dev>
In-Reply-To: <82242.patch.a1582ae7555c@nixpkgs.nixlore.dev>
References: <82242@nixpkgs.nixlore.dev> <82242.patch.a1582ae7555c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82242#discussion_r403459079
X-GitHub-Login: puzzlewolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/disk-filltest/default.nix b/pkgs/tools/system/disk-filltest/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    longDescription = ''
> +      disk-filltest is a tool to check storage disks for coming
> +      failures by write files with pseudo-random data to the current
> +      directory until the disk is full, read the files again
> +      and verify the sequence written. It also can measure
> +      read/write speed while filling the disk.
> +    '';
> +    homepage = https://panthema.net/2013/disk-filltest;

```suggestion
    homepage = "https://panthema.net/2013/disk-filltest";
```
NixOS/rfcs#45
