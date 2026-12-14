From: "sheeeng" <sheeeng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] topf: init at 0.6.2
Date: Mon, 14 Dec 2026 09:25:24 +0000
Message-ID: <559285.rc4910691333@nixpkgs.nixlore.dev>
In-Reply-To: <559285.patch.951fbd8ab85f@nixpkgs.nixlore.dev>
References: <559285@nixpkgs.nixlore.dev> <559285.patch.951fbd8ab85f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559285#discussion_r4910691333
X-GitHub-Login: sheeeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/topf/package.nix b/pkgs/by-name/to/topf/package.nix

```suggestion
    changelog = "https://github.com/postfinance/topf/releases/tag/${finalAttrs.src.tag}";
```
