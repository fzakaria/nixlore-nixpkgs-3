From: "azazel75" <azazel75@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernetes: 1.9.1 -> 1.10
Date: Wed, 23 May 2018 14:49:26 +0000
Message-ID: <38445.c391375755@nixpkgs.nixlore.dev>
In-Reply-To: <38445@nixpkgs.nixlore.dev>
References: <38445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38445#issuecomment-391375755
X-GitHub-Login: azazel75
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, @johanot , you beat me! I too have a similar branch here https://github.com/azazel75/nixpkgs/tree/kube-1.10 . All the enabled tests pass.

From what I can see, the differences between ou two branches are the follow:

- You've set VMs memory to 2GB and I to 1.5GB 
- I've updated not only the addons versions but also the difinition jsons as they are shipped in 1.10.3
- I've kept the etcd update from @steveeJ patch
