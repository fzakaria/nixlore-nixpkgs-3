From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] arm-frc-linux-gnueabi-gcc: init at 4.9.4
Date: Wed, 11 Apr 2018 20:19:49 +0000
Message-ID: <24578.c380582790@nixpkgs.nixlore.dev>
In-Reply-To: <24578@nixpkgs.nixlore.dev>
References: <24578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24578#issuecomment-380582790
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So this is a pretty big build. I'm wondering if we can replace it with the new GCC cross compilation stuff? I definitely don't want to break anything if people are using this but our build farm can only build so much. These can take quite a while especially on Aarch64:

https://hydra.nixos.org/build/58556003

/cc @Ericson2314
