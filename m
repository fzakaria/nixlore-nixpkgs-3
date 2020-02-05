From: "jakubgs" <jakubgs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixpkgs/brlaser: upgrade to v6
Date: Wed, 05 Feb 2020 00:54:03 +0000
Message-ID: <79246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79246
X-GitHub-Login: jakubgs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Why

It introduces support for several additional Brother printers:
```
Brother HL-2030 series
Brother HL-2140 series
Brother HL-2220 series
Brother HL-2270DW series
Brother HL-5030 series
Brother DCP-L2520D series
```
https://github.com/pdewacht/brlaser/releases/tag/v6

### Testing

I've tested this on Linux with HL-2140 and it works without any issues.

### Notify maintainers

@StijnDW

---
GitHub: https://github.com/NixOS/nixpkgs/pull/79246
base-commit: 2ec5c4adf9e7357f11270243a8a591e5243a2151
