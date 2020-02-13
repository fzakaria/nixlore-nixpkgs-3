From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: zoom-us can't change pulseaudio sinks
Date: Thu, 13 Feb 2020 19:17:09 +0000
Message-ID: <80042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80042
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
When I am in a Zoom conference call I cannot, using `pavucontrol` or `pacmd` change it's sink from my laptop's speakers to my headphones.

**To Reproduce**
1. Start Zoom and enter a meeting
2. Connect headphones
3. Attempt to set Zoom's sink using `pavucontrol`

**Expected behavior**
I'd expect to be able to move Zoom across sinks, like I can any other application (Firefox, for example, works fine.)


**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.5.2, NixOS, 20.03pre212208.8130f3c1c2b (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.2`
 - channels(root): `"nixos-20.03pre212208.8130f3c1c2b"`
 - channels(bemeurer): `"home-manager"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: zoom-us
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/80042
