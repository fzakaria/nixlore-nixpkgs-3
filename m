From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: add types.function
Date: Wed, 14 Mar 2018 03:55:46 +0000
Message-ID: <36954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36954
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I am writing a mail system and I have lots of module options`mkOption` that are functions.
Sadly there is no types.function like there are types.str, types.nullOr, types.path ... it is useful for the user when generating the doc, and also helps prventing silly mistakes (like hte one I just had with my code :'( ).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/36954
