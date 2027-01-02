From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.{hassette,hassette-client,hassette-wire}: init at 0.70.0
Date: Sat, 02 Jan 2027 04:40:16 +0000
Message-ID: <582923.rc5120674194@nixpkgs.nixlore.dev>
In-Reply-To: <582923.patch.8dc565fe8df3@nixpkgs.nixlore.dev>
References: <582923@nixpkgs.nixlore.dev> <582923.patch.8dc565fe8df3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582923#discussion_r5120674194
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20270102044016.UJsSuBRLcUeDy_YhNPPmPfxx39xs_TIdf9b8uBYZ1Y4@z>

> diff --git a/pkgs/servers/home-assistant/custom-components/hassette/package.nix b/pkgs/servers/home-assistant/custom-components/hassette/package.nix

```suggestion
    changelog = "https://github.com/NodeJSmith/hass-hassette/blob/${finalAttrs.src.tag}/CHANGELOG.md";
```
