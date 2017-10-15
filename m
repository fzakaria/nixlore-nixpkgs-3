From: "vyp" <vyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: X Windows freezes on launch since upgrading to 17.03
Date: Sun, 15 Oct 2017 01:03:31 +0000
Message-ID: <29290.c336678277@nixpkgs.nixlore.dev>
In-Reply-To: <29290@nixpkgs.nixlore.dev>
References: <29290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29290#issuecomment-336678277
X-GitHub-Login: vyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perhaps then look into ways of running hardware tests for your laptop, if possible?

I don't know why you would be missing packages though. :( To begin with, maybe try setting your `environment.systemPackages` to only include google-chrome (temporarily) and see if that still works or not.
