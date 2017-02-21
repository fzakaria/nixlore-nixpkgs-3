From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to build NixOS image on master
Date: Tue, 21 Feb 2017 16:50:30 +0000
Message-ID: <21294.c281403518@nixpkgs.nixlore.dev>
In-Reply-To: <21294@nixpkgs.nixlore.dev>
References: <21294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21294#issuecomment-281403518
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks like a broader issue with nested KVM. It makes me sad, but not specific to NixOS image building (until we get rid of unnecessary VMs in it).

#21943
