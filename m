From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/tests/flannel fails
Date: Fri, 31 Jan 2020 00:27:07 +0000
Message-ID: <74941.c580525529@nixpkgs.nixlore.dev>
In-Reply-To: <74941@nixpkgs.nixlore.dev>
References: <74941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74941#issuecomment-580525529
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cc @johanot.

@x123 Feel free to PR your port anyways, we can mark the test as `broken` like
```
meta = {
  https://github.com/NixOS/nixpkgs/issues/74941
  broken = true;
};
```
