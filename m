From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: Sandbox the service using systemd
Date: Wed, 01 May 2019 23:13:22 +0000
Message-ID: <60646.r232792685@nixpkgs.nixlore.dev>
In-Reply-To: <60646@nixpkgs.nixlore.dev>
References: <60646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60646#pullrequestreview-232792685
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm glad to see another attempt at this. @dasJ do you have a test plan you will document here? Do you have any volunteers to run this module in a variety of production environments? 19.09 is a bit off still so now is a great time to get documented testing underway. See my comments from the last attempt: https://github.com/NixOS/nixpkgs/pull/56255#issuecomment-480774472

I still don't use nginx so am not sure how valid my comments/concerns are, but I'd like to be really sure that the testing involved with this PR is solid as it sets the precedent for apache httpd.
