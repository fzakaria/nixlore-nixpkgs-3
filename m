From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Collisions between firmware-linux-nonfree-0.41 and linux-3.12.20
Date: Tue, 03 Jun 2014 08:16:41 +0000
Message-ID: <2814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2814
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

During the last upgrade I'm getting tens of collisions like these:

```
collision between `/nix/store/2vm72m5pynf29b2zy3gcac0yyf47rgx1-firmware-linux-nonfree-0.41/lib/
firmware/kaweth/new_code.bin' and `/nix/store/dz6zy6nl00w80b3qi1sf5hkk49l6z793-linux-3.12.20/li
b/firmware/kaweth/new_code.bin' at /nix/store/9z6d76pz8rr7gci2n3igh5dqi7ac5xqj-builder.pl line 
69.
collision between `/nix/store/2vm72m5pynf29b2zy3gcac0yyf47rgx1-firmware-linux-nonfree-0.41/lib/
firmware/kaweth/new_code_fix.bin' and `/nix/store/dz6zy6nl00w80b3qi1sf5hkk49l6z793-linux-3.12.2
0/lib/firmware/kaweth/new_code_fix.bin' at /nix/store/9z6d76pz8rr7gci2n3igh5dqi7ac5xqj-builder.
pl line 69.
collision between `/nix/store/2vm72m5pynf29b2zy3gcac0yyf47rgx1-firmware-linux-nonfree-0.41/lib/
firmware/kaweth/trigger_code.bin' and `/nix/store/dz6zy6nl00w80b3qi1sf5hkk49l6z793-linux-3.12.2
0/lib/firmware/kaweth/trigger_code.bin' at /nix/store/9z6d76pz8rr7gci2n3igh5dqi7ac5xqj-builder.
pl line 69.
[...]
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/2814
