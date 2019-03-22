From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teleport: 2.4.1 -> 3.1.8
Date: Fri, 22 Mar 2019 01:44:07 +0000
Message-ID: <57864.c475464882@nixpkgs.nixlore.dev>
In-Reply-To: <57864@nixpkgs.nixlore.dev>
References: <57864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57864#issuecomment-475464882
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @worldofpeace probably an issue for upstream or a service module. Or do you think it needs to be addressed in this packaging?

homebrew has done something interesting https://github.com/Homebrew/homebrew-core/blob/master/Formula/teleport.rb

I don't think it resolves that issue completely, so maybe it should be left alone for now.
And yes service a module would improve this.
