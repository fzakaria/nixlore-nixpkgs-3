From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dwarf-fortress: TWBT & Lazy Pack
Date: Thu, 05 Jul 2018 21:54:28 +0000
Message-ID: <43081.c402864171@nixpkgs.nixlore.dev>
In-Reply-To: <43081@nixpkgs.nixlore.dev>
References: <43081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43081#issuecomment-402864171
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok after #43085 you should be able to do ```(dwarf-fortress-original.override ({ dfVersion = "0.44.10"; }))```
