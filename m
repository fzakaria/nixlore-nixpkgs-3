From: "stesie" <stesie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] idea.phpstorm: 10.0.4 -> 2016.2.1
Date: Tue, 30 Aug 2016 07:36:47 +0000
Message-ID: <18098.c243357715@nixpkgs.nixlore.dev>
In-Reply-To: <18098@nixpkgs.nixlore.dev>
References: <18098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18098#issuecomment-243357715
X-GitHub-Login: stesie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, there was this licensing change changing the whole IntelliJ Toolbox to a subscription model.

And I agree that it may be helpful to owners of the old license to add some `idea.phpstorm10`.  Contrary there's already some inconsistency between IDEA (where multiple versions are available) and PyCharm (where only version 2016 is available, i.e. subscription version)

I'll follow up here adding `idea.phpstorm10` back (tonight or so)
