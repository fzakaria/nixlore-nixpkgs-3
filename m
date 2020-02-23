From: "Zhen-hao" <Zhen-hao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: postgresql fails to start if dataDir is not default
Date: Sun, 23 Feb 2020 05:24:26 +0000
Message-ID: <80827.c590028853@nixpkgs.nixlore.dev>
In-Reply-To: <80827@nixpkgs.nixlore.dev>
References: <80827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80827#issuecomment-590028853
X-GitHub-Login: Zhen-hao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it works if I set it to `drwxr-xr-x`
but `/data1` is created by the build/installation. why doesn't it set the right permission?
