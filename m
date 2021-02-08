From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fontconfig: Enable color emoji as a fallback
Date: Mon, 08 Feb 2021 09:12:03 +0000
Message-ID: <86601.c774994399@nixpkgs.nixlore.dev>
In-Reply-To: <86601@nixpkgs.nixlore.dev>
References: <86601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86601#issuecomment-774994399
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar indeed, Chrom(e|ium) just works now! I only have

```nix
{
    fonts = with pkgs; [
      noto-fonts-emoji
      # ... unrelated others
    ];
}
```

now. I'll close this.
