From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python-scipy doesn't register properly in python's searchpatch
Date: Tue, 17 Jun 2014 11:47:59 +0000
Message-ID: <528.c46296746@nixpkgs.nixlore.dev>
In-Reply-To: <528@nixpkgs.nixlore.dev>
References: <528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/528#issuecomment-46296746
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see. This is due to the fact we're not using eggs anymore. We have to either fix recursive pth loader or consider moving to wheels. Could you open another issue?

cc @chaoflow
