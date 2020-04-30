From: "charlycoste" <charlycoste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python-keystoneclient
Date: Thu, 30 Apr 2020 09:59:29 +0000
Message-ID: <86387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86387
X-GitHub-Login: charlycoste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

`python-keystoneclient` is a commandline client for OpenStack authentication and a requirement for any other OpenStack client, like [python-swiftclient](https://nixos.org/nixos/packages.html?attr=swiftclient&channel=nixos-20.03) which is already packaged for nix but can't handle new OpenStack authentication system :

    Auth versions 2.0 and 3 require python-keystoneclient, install it or use Auth
    version 1.0 which requires ST_AUTH, ST_USER, and ST_KEY environment
    variables to be set or overridden with -A, -U, or -K.


**Metadata**

* homepage URL: https://docs.openstack.org/python-keystoneclient/latest/
* source URL: https://github.com/openstack/python-keystoneclient
* license: asl20
* platforms: all

---
GitHub: https://github.com/NixOS/nixpkgs/issues/86387
