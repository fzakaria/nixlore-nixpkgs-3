From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [NixOS 19.03] CUPS isn't autostarting
Date: Wed, 06 Mar 2019 15:18:39 +0000
Message-ID: <56967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56967
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

CUPS no longer auto starts for me. Configuration is:

```
  services.printing = {
    enable = true;
    webInterface = false;
  };
```

I can start it myself with:

```
systemctl start cups.service
```

But services.printing.enable should do that for me.

### Steps to reproduce



## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/56967
