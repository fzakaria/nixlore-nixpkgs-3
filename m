From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sysdig: remove broken patchelf call
Date: Fri, 29 Sep 2017 16:08:25 +0000
Message-ID: <29931.c333168981@nixpkgs.nixlore.dev>
In-Reply-To: <29931@nixpkgs.nixlore.dev>
References: <29931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29931#issuecomment-333168981
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok. I think the problem was here, that new libraries where added. I suspect that in earlier versions the builds system was broken and was was by using patchelf.
