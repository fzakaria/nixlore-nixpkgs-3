From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.grandalf: init at 0.6
Date: Tue, 22 Jan 2019 01:11:37 +0000
Message-ID: <54403.c456237663@nixpkgs.nixlore.dev>
In-Reply-To: <54403@nixpkgs.nixlore.dev>
References: <54403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54403#issuecomment-456237663
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @worldofpeace There are so many python packages that just stick `pytestrunner` into the `setup_requires` without conditional requirement. Are we suggesting to patch all of them? 

Certain people, including me, are willing to take things to the point of impracticality :smile: 


>
> Or should we tell the `pytestrunner` author to change their README to always choose conditional requirement.

Yes, I feel like this should be done in addition to patching this for now.
We may eventually, to push its adoption, pr the change to people who aren't already doing this.
