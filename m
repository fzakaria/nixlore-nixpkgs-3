From: "ob7" <ob7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Pass an IP address as kernel parameter?
Date: Thu, 06 Jul 2017 08:07:43 +0000
Message-ID: <27166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27166
X-GitHub-Login: ob7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm installing nixos on VM's on a dedicated.  To automate this, I need to somehow pass the VM's failover IP to the installer at boot, so that it can automate the networking setup for me.

Any ideas on how this would be possible?

I'll need have it saved as a environment variable so I can run post networking commands via the configuration.nix that reference a variable rather than a static value.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/27166
