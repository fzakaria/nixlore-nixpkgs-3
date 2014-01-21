From: "cillianderoiste" <cillianderoiste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot boot 14.02 pre on AMD UEFI system
Date: Tue, 21 Jan 2014 13:05:29 +0000
Message-ID: <1559.c32883000@nixpkgs.nixlore.dev>
In-Reply-To: <1559@nixpkgs.nixlore.dev>
References: <1559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1559#issuecomment-32883000
X-GitHub-Login: cillianderoiste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, so it might be a firmware problem, which model is it? You could also try modprobe.blacklist=radeonfb
