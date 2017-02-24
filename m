From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Confusing appearance of postgresql on brand new system with only httpd running
Date: Fri, 24 Feb 2017 00:20:03 +0000
Message-ID: <23120.c282165025@nixpkgs.nixlore.dev>
In-Reply-To: <23120@nixpkgs.nixlore.dev>
References: <23120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23120#issuecomment-282165025
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think, this link should be broken unconditionally. In my scenario apache-httpd is used solely for SVN web interface, and while I have running Postgresql instance, they are orthogonal (postgresql is acompanied by tomcat container/nginx pair)
