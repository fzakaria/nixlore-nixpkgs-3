From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openssh: "No user exists for uid"
Date: Fri, 17 Nov 2017 04:41:54 +0000
Message-ID: <31762.c345143879@nixpkgs.nixlore.dev>
In-Reply-To: <31762@nixpkgs.nixlore.dev>
References: <31762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31762#issuecomment-345143879
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is quality debugging! Indeed, this is caused by `glibc: 2.25-49 -> 2.26-75`. We are tracking it in #31700. In the meantime, there is a workaround: https://github.com/NixOS/nixpkgs/issues/31700#issuecomment-345051762.
