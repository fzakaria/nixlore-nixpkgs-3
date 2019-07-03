From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools: use skopeo on the right platform
Date: Wed, 03 Jul 2019 13:22:42 +0000
Message-ID: <63865.c508090747@nixpkgs.nixlore.dev>
In-Reply-To: <63865@nixpkgs.nixlore.dev>
References: <63865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63865#issuecomment-508090747
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dingxiangfei2009 the reason is that not all build machines support nested kvm, so they emulate x86 and are slow.   so this is why it's failing. Not because there is something wrong with the test.

Lets get this merged
