From: "leo60228" <leo60228@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xpra 2.x is EOL
Date: Tue, 28 Jan 2020 13:51:26 +0000
Message-ID: <78707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78707
X-GitHub-Login: leo60228
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
> If your distributor ships an older version or an EOL version, you should complain to them for not updating a package with known bugs and serious vulnerabilities (more info here: wiki/Packaging/DistributionPackages).

| Version | EOL Date |
| --- | --- |
| v0.14.x | 2017-01 (was LTS) |
| v0.15.x | 2016-02 |
| v0.16.x | 2016-03 |
| v0.17.x | 2016-10 |
| v2.0.x | 2017-07 |
| v2.1.x | 2017-12 |
| v2.2.x | 2018-05 |
| v2.3.x | 2018-10 |
| v2.4.x | 2019-03 |
| v2.5.x | 2019-09 |

NixOS currently has Xpra 2.5.3.

**Metadata**
```
 - system: `"x86_64-linux"`                                                                                                                  
 - host os: `Linux 5.3.1, NixOS, 20.03pre194293.2436c27541b (Markhor)`                                                                       
 - multi-user?: `yes`                                                                                                                        
 - sandbox: `yes`                                                                                                                            
 - version: `nix-env (Nix) 2.3`                                                                                                              
 - channels(root): `"unstable-20.03pre208413.e1eedf29e5d, nixos-20.03pre194293.2436c27541b"`                                                 
 - channels(leo60228): `"unstable-20.03pre207249.7e8454fb856, nixos-19.03.172361.cf3e277dd0b"`                                               
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`                                                                             
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: xpra
# a list of nixos modules affected by the problem
module: xpra
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/78707
