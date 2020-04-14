From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Segmentation fault when node script run in nixos test
Date: Tue, 14 Apr 2020 15:19:45 +0000
Message-ID: <85231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85231
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Weird segmentation fault when node script run in nixos test

**To Reproduce**
Steps to reproduce the behavior:
1. `nix run git+http://gitlab.comics.unina.it/NS-Thesis/SecureP2PSocialNetworks.git#checks.x86_64-linux.net.driver -c nixos-run-vms`
2. in the qemu window access as root
3. `hyperchat`
4. Input `a` when prompted for the room
5. Segmentation fault
**Expected behavior**
No segmentation fault occurs

**Screenshots**
If applicable, add screenshots to help explain your problem.

**Additional context**
No segmentation fault occurs whn the script is run outside the vm.

**Notify maintainers**
@goibhniu @gilligan @cko

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/85231
