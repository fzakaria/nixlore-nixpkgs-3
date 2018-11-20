From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] NetLogo: init 6.0.4
Date: Tue, 20 Nov 2018 06:46:01 +0000
Message-ID: <49376.c440162706@nixpkgs.nixlore.dev>
In-Reply-To: <49376@nixpkgs.nixlore.dev>
References: <49376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49376#issuecomment-440162706
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dpaetzel This looks good to merge, just need to test it one more time.

One last nit-pick would be that `name = "NetLogo-${version}";` doesn't match the derivation naming guidelines, where everything should just be lowercase. So `netlogo`.
