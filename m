From: "dpaetzel" <dpaetzel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] NetLogo: init 6.0.4
Date: Tue, 20 Nov 2018 09:08:10 +0000
Message-ID: <49376.c440197146@nixpkgs.nixlore.dev>
In-Reply-To: <49376@nixpkgs.nixlore.dev>
References: <49376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49376#issuecomment-440197146
X-GitHub-Login: dpaetzel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> One last nit-pick would be that `name = "NetLogo-${version}";` doesn't match the derivation naming guidelines, where everything should just be lowercase. So `netlogo`.

Oh, you're right. Does that mean that the commit message should also be “netlogo: …”?
