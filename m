From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `azure-agent` needs to be updated to 2.2.x
Date: Sun, 13 May 2018 19:19:15 +0000
Message-ID: <39582.c388649589@nixpkgs.nixlore.dev>
In-Reply-To: <39582@nixpkgs.nixlore.dev>
References: <39582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39582#issuecomment-388649589
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jbgi thanks for sharing this. Do you just use the agent for initial provisioning, or is it used for extensions as well (I assume that most or all extensions wouldn't work on NixOS).

I'm just wondering, initial provisioning is pretty straightforward I think, I'm tempted to see if I can replace it with a simple bash script and get my images even smaller (and potentially more stable).
