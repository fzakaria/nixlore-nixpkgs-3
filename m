From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kage: init at 0.20.0
Date: Tue, 06 Oct 2026 19:57:27 +0000
Message-ID: <554077.rc4199847190@nixpkgs.nixlore.dev>
In-Reply-To: <554077.patch.2267de5fb31b@nixpkgs.nixlore.dev>
References: <554077@nixpkgs.nixlore.dev> <554077.patch.2267de5fb31b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554077#discussion_r4199847190
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261006195727.DL8b1IL62lfdxpS2e6VY82FyjQCbVLx3IKBUFYAfn-0@z>

> diff --git a/pkgs/by-name/ka/kage/package.nix b/pkgs/by-name/ka/kage/package.nix
> @@ -0,0 +1,83 @@
> [...]
> +
> +  meta = {
> +    description = "Terminal XMPP client with E2E encryption and voice calls";
> +    homepage = "https://github.com/jim-ww/kage";
> +    license = [
> +      lib.licenses.gpl3Only
> +      lib.licenses.bsd2
> +    ];

```suggestion
    license = lib.licenses.gpl3Only;
```
