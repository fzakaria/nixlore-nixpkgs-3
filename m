From: "chris-martin" <chris-martin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: How to enable enableOfficialBranding on Firefox?
Date: Mon, 20 Nov 2017 03:31:04 +0000
Message-ID: <31843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31843
X-GitHub-Login: chris-martin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I saw the option in the source code and was expecting to be able to install something like

```nix
firefox.override { enableOfficialBranding = true; }
```

but this package doesn't seem to have an `override` attribute like most.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/31843
