From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libglvnd broken on darwin
Date: Thu, 23 May 2019 17:11:10 +0000
Message-ID: <61921.c495305069@nixpkgs.nixlore.dev>
In-Reply-To: <61921@nixpkgs.nixlore.dev>
References: <61921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61921#issuecomment-495305069
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think putting something like ```isDarwin``` or ```isELF``` in the bash function itself would be preferred
