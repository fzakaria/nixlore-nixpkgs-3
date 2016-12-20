From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to build NixOS image on master
Date: Tue, 20 Dec 2016 18:58:44 +0000
Message-ID: <21294.c268326998@nixpkgs.nixlore.dev>
In-Reply-To: <21294@nixpkgs.nixlore.dev>
References: <21294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21294#issuecomment-268326998
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

TBC, the hierarchy is as follows:

1. Mac OS, using VMWare with nested virt to run:
2. NixOS, using KVM to run:
3. Whatever the `runInLinuxVM` tries to do

This also worked 100% fine on the earlier nixpkgs on the exact same middle (NixOS) host (a few minutes apart)
