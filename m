From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fabric broken
Date: Tue, 20 Aug 2019 19:57:55 +0000
Message-ID: <67112.c523170885@nixpkgs.nixlore.dev>
In-Reply-To: <67112@nixpkgs.nixlore.dev>
References: <67112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67112#issuecomment-523170885
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 19.03:

```
[davidak@ethmoid:~]$ nix-shell -p Fabric --run "Fabric --help"
these paths will be fetched (1.70 MiB download, 10.56 MiB unpacked):
  /nix/store/16l69ny0jndfshbph1l6i8kixcl3j092-python2.7-enum34-1.1.6
  /nix/store/29dwvdanj9j0j7qmad9kq2nw9nj8dkhn-python2.7-bcrypt-3.1.6
  /nix/store/35b9vzmjvgniyxpdcgiib4573496rx23-python2.7-cryptography-2.5
  /nix/store/3fbwi1yq4b9dyq727rys2d2c1pcdj0i0-python2.7-pycparser-2.19
  /nix/store/9cq8i54vxk169vjnximp662qlrmf6fzv-python2.7-packaging-19.0
  /nix/store/a9lf49dq9bn0505gs2h71w0yr1d9kcz6-python2.7-asn1crypto-0.24.0
  /nix/store/admzxfrv54gmppr4f8hc8drpxj4qb23l-python2.7-pyasn1-0.4.5
  /nix/store/crv0068nnwz9cahg6anz0hfr0d332jli-python2.7-invoke-1.2.0
  /nix/store/hi6h9j17mvh31cfkaww03vhrjx7l60vz-python2.7-fabric-2.4.0
  /nix/store/i1c74daj9xzxaw5kfjc6s8sqsa6ay3wc-python2.7-pynacl-1.3.0
  /nix/store/lnpgx7lk7hhppbv7bjmsivygns3cbdbi-python2.7-pyparsing-2.3.1
  /nix/store/s2zxdvr0wlm2i8jz29szss8wmmzvgwwg-python2.7-cryptography-2.5-dev
  /nix/store/v4j9z2c94cidrdk58hmz7jdj3fx6hhdh-python2.7-ipaddress-1.0.22
  /nix/store/wa2jmp3pxdc90qn619lwlpnl63aqxql7-python2.7-cffi-1.12.1-dev
  /nix/store/ycsv4m75b7pwzbwck60h04b01335glpa-python2.7-paramiko-2.4.2
  /nix/store/zm5nf4srpk7300aqvjz9ada5zf5kxqai-python2.7-cffi-1.12.1
  /nix/store/zrpgg1brslzb20prwissnqklgsyc7475-python2.7-six-1.12.0
copying path '/nix/store/a9lf49dq9bn0505gs2h71w0yr1d9kcz6-python2.7-asn1crypto-0.24.0' from 'https://cache.nixos.org'...
copying path '/nix/store/zm5nf4srpk7300aqvjz9ada5zf5kxqai-python2.7-cffi-1.12.1' from 'https://cache.nixos.org'...
copying path '/nix/store/35b9vzmjvgniyxpdcgiib4573496rx23-python2.7-cryptography-2.5' from 'https://cache.nixos.org'...
copying path '/nix/store/16l69ny0jndfshbph1l6i8kixcl3j092-python2.7-enum34-1.1.6' from 'https://cache.nixos.org'...
copying path '/nix/store/crv0068nnwz9cahg6anz0hfr0d332jli-python2.7-invoke-1.2.0' from 'https://cache.nixos.org'...
copying path '/nix/store/v4j9z2c94cidrdk58hmz7jdj3fx6hhdh-python2.7-ipaddress-1.0.22' from 'https://cache.nixos.org'...
copying path '/nix/store/admzxfrv54gmppr4f8hc8drpxj4qb23l-python2.7-pyasn1-0.4.5' from 'https://cache.nixos.org'...
copying path '/nix/store/3fbwi1yq4b9dyq727rys2d2c1pcdj0i0-python2.7-pycparser-2.19' from 'https://cache.nixos.org'...
copying path '/nix/store/lnpgx7lk7hhppbv7bjmsivygns3cbdbi-python2.7-pyparsing-2.3.1' from 'https://cache.nixos.org'...
copying path '/nix/store/zrpgg1brslzb20prwissnqklgsyc7475-python2.7-six-1.12.0' from 'https://cache.nixos.org'...
copying path '/nix/store/wa2jmp3pxdc90qn619lwlpnl63aqxql7-python2.7-cffi-1.12.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/29dwvdanj9j0j7qmad9kq2nw9nj8dkhn-python2.7-bcrypt-3.1.6' from 'https://cache.nixos.org'...
copying path '/nix/store/i1c74daj9xzxaw5kfjc6s8sqsa6ay3wc-python2.7-pynacl-1.3.0' from 'https://cache.nixos.org'...
copying path '/nix/store/9cq8i54vxk169vjnximp662qlrmf6fzv-python2.7-packaging-19.0' from 'https://cache.nixos.org'...
copying path '/nix/store/s2zxdvr0wlm2i8jz29szss8wmmzvgwwg-python2.7-cryptography-2.5-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/ycsv4m75b7pwzbwck60h04b01335glpa-python2.7-paramiko-2.4.2' from 'https://cache.nixos.org'...
copying path '/nix/store/hi6h9j17mvh31cfkaww03vhrjx7l60vz-python2.7-fabric-2.4.0' from 'https://cache.nixos.org'...
/tmp/nix-shell-13754-0/rc: line 1: Fabric: command not found
```

but this works:

```
[davidak@ethmoid:~]$ nix-shell -p Fabric --run "fab --help"
Usage: fab [--core-opts] task1 [--task1-opts] ... taskN [--taskN-opts]
...
```
So i can't reproduce it. Maybe add some more details.

---

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.62, NixOS, 19.03.173202.31d476b8797 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixos-19.03.173202.31d476b8797, nixos-hardware, nixos-unstable-19.09pre186857.239fffc90d7"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
