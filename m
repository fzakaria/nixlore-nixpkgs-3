From: "Thra11" <Thra11@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] castor: init at 0.8.14
Date: Tue, 16 Jun 2020 17:53:59 +0000
Message-ID: <85442.c644916925@nixpkgs.nixlore.dev>
In-Reply-To: <85442@nixpkgs.nixlore.dev>
References: <85442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85442#issuecomment-644916925
X-GitHub-Login: Thra11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure whether I should change the name to castor-browser, since there's already a different castor packaged by some distros: https://repology.org/project/castor

If you click through to some of the packages in that table, you can see that it's actually picked up a mixture of castor the browser and castor the java library. I think the policy in nixpkgs is probably first come first serve, so as the first castor package, this would get to be called simply "castor". There's no guarantee that the other castor will ever be in nixpkgs either.
