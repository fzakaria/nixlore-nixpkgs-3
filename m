From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mkForce on environment.etc.*.source does not have "forcing" effect
Date: Mon, 02 Mar 2015 21:36:13 +0000
Message-ID: <6161.c76830584@nixpkgs.nixlore.dev>
In-Reply-To: <6161@nixpkgs.nixlore.dev>
References: <6161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6161#issuecomment-76830584
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nbp: I was just testing, now at 14.12.471.1f09b77 (Caterpillar), and the issue is gone: mkForce really does force that value :-)

Did you fix it? Where? I don't see anything relevant in range https://github.com/NixOS/nixpkgs/compare/61adf9e27fca4dc44d25c0925b52841f92cfa37a...1f09b7763408792fcbbb6fd57aced09ebbb558c4. Now I'm confused as to what happened with my system earlier...
