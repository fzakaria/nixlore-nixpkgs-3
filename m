From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 18.03 manual error : mkfs.fat doesn't have -L flag
Date: Tue, 17 Apr 2018 10:48:45 +0000
Message-ID: <38674.c381945334@nixpkgs.nixlore.dev>
In-Reply-To: <38674@nixpkgs.nixlore.dev>
References: <38674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38674#issuecomment-381945334
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The LVM example is meant as an additional way to explore. Simply following the command in the order presented is not promising.

I'd suggest to leave out the logical volume setup code. Users with LVM knowledge probably know how to operate `pvcreate` and friends. For users without LVM knowledge this is probably misleading.
