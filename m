From: "joncfoo" <joncfoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: networking.dnsExtensionMechanism = true as default breaks my DNS queries in 17.03
Date: Wed, 04 Oct 2017 18:29:33 +0000
Message-ID: <24433.c334248075@nixpkgs.nixlore.dev>
In-Reply-To: <24433@nixpkgs.nixlore.dev>
References: <24433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24433#issuecomment-334248075
X-GitHub-Login: joncfoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I spent ~45 minutes trying to work out why DNS wasn't working when I connected my laptop to another wifi router - my phone worked fine but not NixOS.  Disabling `networking.dnsExtensionMechanism` solved the problem (thanks to this thread).

I think this option should be disabled by default.
