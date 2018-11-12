From: "iimog" <iimog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hmmer: 3.1b2 -> 3.2.1
Date: Mon, 12 Nov 2018 23:37:16 +0000
Message-ID: <50284.c438070943@nixpkgs.nixlore.dev>
In-Reply-To: <50284@nixpkgs.nixlore.dev>
References: <50284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50284#issuecomment-438070943
X-GitHub-Login: iimog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @timokau for digging up this information. I didn't realize that I will break aarch64 support. I personally do not need it and agree that we do not need to support it if upstream does not. So do I need to change the `platforms` attribute to reflect that?
