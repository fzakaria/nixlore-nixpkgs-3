From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.asciimatics: init at 1.10.0
Date: Wed, 23 Jan 2019 05:58:46 +0000
Message-ID: <54404.r195356968@nixpkgs.nixlore.dev>
In-Reply-To: <54404@nixpkgs.nixlore.dev>
References: <54404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54404#pullrequestreview-195356968
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Ran tests locally but they obviously will still fail because of the issues with pillow.
Though I think it should be fine.

Thanks a lot for your investigation on trying to run tests that need a pty emulator.
Your suggested setup could still be useful elsewhere in nixpkgs, and I will use this as a reference if the need arise.

Reviewed-by: worldofpeace <worldofpeace@users.noreply.github.com>
