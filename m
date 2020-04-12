From: "endocrimes" <endocrimes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pico-8: init at 0.1.12c
Date: Sun, 12 Apr 2020 15:44:39 +0000
Message-ID: <84999.r391869989@nixpkgs.nixlore.dev>
In-Reply-To: <84999@nixpkgs.nixlore.dev>
References: <84999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84999#pullrequestreview-391869989
X-GitHub-Login: endocrimes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Excited to not have to `steam-run` this any more :D
```
[nixpkgs(master)] $ cd ~/Downloads                                                                                                                                                                                                      
[Downloads] $ nix-prefetch-url file://$PWD/pico-8_0.1.12c_amd64.zip                                                                                                                                                                     
[8.1 MiB DL]                                                                                                                                                                                                                            
path is '/nix/store/v4f4f6fz30czl1p83gjbs2b5j96sq0jg-pico-8_0.1.12c_amd64.zip'                                                                                                                                                          
```
Result of `nixpkgs-review pr 84999` [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:
- pico-8

Screenshot of game running in a `nix-shell`:

![image](https://user-images.githubusercontent.com/1330683/79073116-04511880-7ce5-11ea-8b6f-61b249baf347.png)

Reviewed-by: endocrimes <endocrimes@users.noreply.github.com>
