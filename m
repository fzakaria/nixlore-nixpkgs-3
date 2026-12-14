From: "sheeeng" <sheeeng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] topf: init at 0.6.2
Date: Mon, 14 Dec 2026 09:30:40 +0000
Message-ID: <559285.rc4910754635@nixpkgs.nixlore.dev>
In-Reply-To: <559285.patch.f6ada6a7f1fe@nixpkgs.nixlore.dev>
References: <559285@nixpkgs.nixlore.dev> <559285.patch.f6ada6a7f1fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559285#discussion_r4910754635
X-GitHub-Login: sheeeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214093040.T-b6PBngAULzLyScC4DdZRoKwf_KTiiMPwsmM4M_xk0@z>

> diff --git a/pkgs/by-name/to/topf/package.nix b/pkgs/by-name/to/topf/package.nix

```diff
-    changelog = "https://github.com/postfinance/topf/releases/tag/v${finalAttrs.version}";
+    changelog = "https://github.com/postfinance/topf/releases/tag/${finalAttrs.src.tag}";
```
