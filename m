From: "jgertm" <jgertm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lumo: init
Date: Fri, 12 Jan 2018 19:04:36 +0000
Message-ID: <33691.c357325956@nixpkgs.nixlore.dev>
In-Reply-To: <33691@nixpkgs.nixlore.dev>
References: <33691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33691#issuecomment-357325956
X-GitHub-Login: jgertm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just discovered this: 
```bash
> lumo                                                                                                                                                                                                    
lumo: lumo: no version information available (required by lumo)                                                                                                                                                                                               
lumo: lumo: no version information available (required by lumo)
lumo: lumo: no version information available (required by lumo)
lumo: lumo: no version information available (required by lumo)
lumo: lumo: no version information available (required by lumo)
lumo: lumo: no version information available (required by lumo)
lumo: lumo: no version information available (required by lumo)
lumo: lumo: no version information available (required by lumo)
lumo: lumo: no version information available (required by lumo)
lumo: lumo: no version information available (required by lumo)
lumo: lumo: no version information available (required by lumo)
lumo: lumo: no version information available (required by lumo)
lumo: lumo: no version information available (required by lumo)
lumo: lumo: no version information available (required by lumo)
lumo: lumo: no version information available (required by lumo)
lumo: lumo: no version information available (required by lumo)
lumo: lumo: no version information available (required by lumo)
lumo: lumo: no version information available (required by lumo)
lumo: lumo: no version information available (required by lumo)
lumo: lumo: no version information available (required by lumo)
lumo: lumo: no version information available (required by lumo)
lumo: lumo: no version information available (required by lumo)
lumo: lumo: no version information available (required by lumo)
lumo: symbol lookup error: lumo: undefined symbol: 
```
after removing `pkgs.nodejs-8_x` from my `environment.systemPackages`.

Let's hold off on merging this. Any input is thoroughly appreciated though.
