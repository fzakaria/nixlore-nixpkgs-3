From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix `gd` build on Darwin
Date: Sat, 11 Jun 2016 17:40:52 +0000
Message-ID: <16119.c225379583@nixpkgs.nixlore.dev>
In-Reply-To: <16119@nixpkgs.nixlore.dev>
References: <16119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16119#issuecomment-225379583
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@utdemir if you list it as "nativeBuildInputs" it will only be needed by builders - not at runtime
