From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The configure-from-EC2-userdata feature appears to have a rare race condition
Date: Wed, 15 Feb 2017 16:38:37 +0000
Message-ID: <22830.c280063336@nixpkgs.nixlore.dev>
In-Reply-To: <22830@nixpkgs.nixlore.dev>
References: <22830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22830#issuecomment-280063336
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Testing this change is now really unpleasant because anything using KVM inside my NixOS VM (under VMWare) seems to have stopped working, so VM tests are unusable for me 😦 I wonder what broke it, since I wrote the initial implementation under the same VM and KVM worked fine...
