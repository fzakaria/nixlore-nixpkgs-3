From: "ts468" <ts468@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos networking: add vswitch option
Date: Fri, 25 Sep 2015 10:03:52 +0000
Message-ID: <10000.c143178751@nixpkgs.nixlore.dev>
In-Reply-To: <10000@nixpkgs.nixlore.dev>
References: <10000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10000#issuecomment-143178751
X-GitHub-Login: ts468
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@offlinehacker Could you maybe have another look at the updated version, please?
Also, why is the ovsdb service started with `--private-key=db:Open_vSwitch,SSL,private_key --certificate=db:Open_vSwitch,SSL,certificate --bootstrap-ca-cert=db:Open_vSwitch,SSL,ca_cert\SL,ca_cert`? Are that safe defaults? I'm tempted to add a `extraOvsdbFlags` option to openvswitch where such settings could go into. What do you think?
