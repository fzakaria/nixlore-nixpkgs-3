From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: AMDGPU driver doesn't work on Pitcairn GPU. [6.topic: nixos]
Date: Mon, 06 Nov 2017 19:41:49 +0000
Message-ID: <31301.c342262949@nixpkgs.nixlore.dev>
In-Reply-To: <31301@nixpkgs.nixlore.dev>
References: <31301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31301#issuecomment-342262949
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like amdgpu has some serious problems when run from an initrd: check this [report](https://bugzilla.redhat.com/show_bug.cgi?id=1499580).
I have the black screen/hang myself (RX 480). I'm not sure about X.org.
