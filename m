From: "mikefaille" <mikefaille@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vagrant: 1.8.7 -> 1.9.1
Date: Sat, 17 Dec 2016 23:46:17 +0000
Message-ID: <21173.c267794367@nixpkgs.nixlore.dev>
In-Reply-To: <21173@nixpkgs.nixlore.dev>
References: <21173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21173#issuecomment-267794367
X-GitHub-Login: mikefaille
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In my Vagrantfile, I use :   
config.vm.synced_folder ".", "/vagrant", type: "virtualbox"

To make it work, I need vbagent in my box. Then, when it needed, I must rebuild my vms images using packer.
