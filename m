From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [tracking] aarch64 build on Packet Type 2A
Date: Wed, 06 Dec 2017 15:32:47 +0000
Message-ID: <31606.c349675127@nixpkgs.nixlore.dev>
In-Reply-To: <31606@nixpkgs.nixlore.dev>
References: <31606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31606#issuecomment-349675127
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep. And with `gic-version=host` it also works on machines with GICv2 (such as the Jetson TX1). I wonder who decided the default value for that option... Anyway, done in https://github.com/NixOS/nixpkgs/commit/b2e315f97f645fc70627febd43ddd62dd4de1412
