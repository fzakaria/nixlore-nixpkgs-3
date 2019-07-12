From: "angristan" <angristan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ansible: 2.8.1 -> 2.8.2
Date: Fri, 12 Jul 2019 16:20:51 +0000
Message-ID: <64671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64671
X-GitHub-Login: angristan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

ansible: 2.8.1 -> 2.8.2

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
```sh
stanislas@nixpsla ~/nixpkgs> (ansible/update/2.8.2|✚1) ./result/bin/ansible --version
ansible 2.8.2
  config file = None
  configured module search path = ['/home/stanislas/.ansible/plugins/modules', '/usr/share/ansible/plugins/modules']
  ansible python module location = /nix/store/1ip77rqvv64ijkm67d3pmy6vzsd2fz4v-python3.7-ansible-2.8.2/lib/python3.7/site-packages/ansible
  executable location = /nix/store/1ip77rqvv64ijkm67d3pmy6vzsd2fz4v-python3.7-ansible-2.8.2/bin/ansible
  python version = 3.7.3 (default, Mar 25 2019, 20:59:09) [GCC 7.4.0]
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/64671
base-commit: b2794431e65017a415cc5d4ee9b709ebbbc56b17
