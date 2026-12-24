From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] limusic: init at 1.5.0
Date: Thu, 24 Dec 2026 15:00:55 +0000
Message-ID: <602861.rc5047529848@nixpkgs.nixlore.dev>
In-Reply-To: <602861.patch.a795474225c9@nixpkgs.nixlore.dev>
References: <602861@nixpkgs.nixlore.dev> <602861.patch.a795474225c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602861#discussion_r5047529848
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224150055.pJNuBb1FglByO32Sgj9ULSkZaruPLwx8ITRbAY_8Tuk@z>

> diff --git a/pkgs/by-name/li/limusic/package.nix b/pkgs/by-name/li/limusic/package.nix

```suggestion
    changelog = "https://github.com/SimoHypers/limusic/releases/tag/${finalAttrs.src.tag}";
```
we already produce a tag in this package. we don't need to produce it twice.
