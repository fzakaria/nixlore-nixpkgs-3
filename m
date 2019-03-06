From: "bbarker" <bbarker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Purescript fail to build on darwin
Date: Wed, 06 Mar 2019 16:35:21 +0000
Message-ID: <42833.c470178788@nixpkgs.nixlore.dev>
In-Reply-To: <42833@nixpkgs.nixlore.dev>
References: <42833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42833#issuecomment-470178788
X-GitHub-Login: bbarker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@paluh, Thanks for the pointer (I don't need 0.12.0) - I'm getting a mysterious build error on my nix on ubuntu system with that overly:

```
installing /nix/store/n74436mqdaxwpn4k5nyhw3y80lp9x3jz-nodejs-10.14.1/lib/node_modules/npm/node_modules/json-schema/draft-00/json-ref                                              
installing /nix/store/n74436mqdaxwpn4k5nyhw3y80lp9x3jz-nodejs-10.14.1/lib/node_modules/npm/node_modules/json-schema/draft-00/links                                                 
installing /nix/stor                                                                                                                                                               
builder for '/nix/store/vh6zs9rvnhdg7jxygbyfvj0zjkgacy3p-nodejs-10.14.1.drv' failed with exit code 2                                                                               
error: build of '/nix/store/29vvgbj7l83vnqaynv3apmzlvcfc4ayv-yarn-1.12.3.drv', '/nix/store/mlfj23w96gjpjrkinz69762nf9a0p5a2-purescript-0.12.1.drv', '/nix/store/vh6zs9rvnhdg7jxygb
yfvj0zjkgacy3p-nodejs-10.14.1.drv' failed                    ```

I'll try it on a NixOS system next to see if that has any difference.
