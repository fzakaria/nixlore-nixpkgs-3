From: "vdemeester" <vdemeester@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cri-o: 1.17.3 -> 1.18.0
Date: Fri, 24 Apr 2020 08:01:22 +0000
Message-ID: <85869.c618865980@nixpkgs.nixlore.dev>
In-Reply-To: <85869@nixpkgs.nixlore.dev>
References: <85869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85869#issuecomment-618865980
X-GitHub-Login: vdemeester
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I don't think `buildGoModule` is needed as the go deps are already vendored?
> 
> Yeah but since `buildGoPackage` is explicitly mentioned as "legacy" I still would like to stick to the new way. WDYT?

Maybe but I don't think we should hold merge this bump for that :angel: (it could be done as a follow-up)
