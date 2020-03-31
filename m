From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uberwriter: renamed to apostrophe
Date: Tue, 31 Mar 2020 09:32:37 +0000
Message-ID: <83503.c606509828@nixpkgs.nixlore.dev>
In-Reply-To: <83503@nixpkgs.nixlore.dev>
References: <83503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83503#issuecomment-606509828
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think getting one or two opinions here would be enough. In `aliases.nix` it says

```
  ### Deprecated aliases - for backward compatibility
```

I don't think it makes sense to try to be backwards compatible to `nixos-unstable` necessarily.
