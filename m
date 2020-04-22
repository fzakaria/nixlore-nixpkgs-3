From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Digitalocean metadata doesn't work anymore after switching to 20.03
Date: Wed, 22 Apr 2020 17:19:20 +0000
Message-ID: <85796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85796
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
It fails to set up metadata as there is no route to the metadata service:

**To Reproduce**
```
[root@localhost:~]# curl  http://169.254.169.254/metadata/v1/hostname
curl: (7) Failed to connect to 169.254.169.254 port 80: No route to hos

```
**Expected behavior**
The metadata service is reachable

**Screenshots**
If applicable, add screenshots to help explain your problem.

**Additional context**
Add any other context about the problem here.

**Notify maintainers**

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
GitHub: https://github.com/NixOS/nixpkgs/issues/85796
