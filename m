From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Support sensible NixOS-on-EC2 startup from userdata
Date: Wed, 04 Mar 2015 23:12:23 +0000
Message-ID: <6662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6662
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I know that lots of people use NixOps, but it'd also be nice to support EC2 autoscaling groups properly. To do that, we'd probably want some way to inject `configuration.nix` and channels into the machine via EC2 user-data. The obvious thing to do would be to just dump `configuration.nix` into the user-data, but unfortunately the field is limited to 16kb.

Anyone have ideas on nice ways to do this? I'm putting it here because it seems largely like a NixOS feature independent of NixOps.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/6662
