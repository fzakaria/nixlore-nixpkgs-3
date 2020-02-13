From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] esptool: 2.7 -> 2.8
Date: Thu, 13 Feb 2020 11:50:28 +0000
Message-ID: <72492.c585718184@nixpkgs.nixlore.dev>
In-Reply-To: <72492@nixpkgs.nixlore.dev>
References: <72492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72492#issuecomment-585718184
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A fix could be to copy the scripts to a different directory than `$out/bin` and only put the wrapper into `$out/bin` so that `espfuse.py` can still import the other module.
