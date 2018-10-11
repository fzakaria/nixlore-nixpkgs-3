From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Installing NixOS in a container with a non-NixOS host is painful
Date: Thu, 11 Oct 2018 00:46:24 +0000
Message-ID: <9884.c428779769@nixpkgs.nixlore.dev>
In-Reply-To: <9884@nixpkgs.nixlore.dev>
References: <9884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9884#issuecomment-428779769
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For reference, https://github.com/erikarvstedt/extra-container project removed this pain for me. I was able to launch NixOS container on Ubuntu 17.10. I've documented 2 main problems in https://github.com/erikarvstedt/extra-container/issues/1, of which one is NixOS problem (the check for /etc/static/os-release), and one is `extra-container` problem (registers service units in wrong directory, which exists only in NixOS).
