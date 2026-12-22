From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iroh-doctor: init at 0.101.0
Date: Tue, 22 Dec 2026 18:25:08 +0000
Message-ID: <605453.rc5021959760@nixpkgs.nixlore.dev>
In-Reply-To: <605453.patch.b1752fdd6323@nixpkgs.nixlore.dev>
References: <605453@nixpkgs.nixlore.dev> <605453.patch.b1752fdd6323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605453#discussion_r5021959760
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ir/iroh-doctor/package.nix b/pkgs/by-name/ir/iroh-doctor/package.nix

```suggestion
    license =
      with lib.licenses;
      OR [
        asl20 # OR
        mit
      ];
```
The default behavior is `AND`
