From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking issue for wrapQtAppsHook
Date: Sun, 06 Oct 2019 15:15:41 +0000
Message-ID: <65399.c538756720@nixpkgs.nixlore.dev>
In-Reply-To: <65399@nixpkgs.nixlore.dev>
References: <65399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65399#issuecomment-538756720
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ttuegel That actually does sound very simple :sparkles: 

If we could set that up we could get a hydra jobset for the PR and I think have them all fixed.
I'm not sure at this point we could block 19.09 on that, we have to release eventually.
But all the fixes that come out of that should be completely fine for backports.
