From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Apache configuration improvements
Date: Tue, 25 Aug 2015 19:24:44 +0000
Message-ID: <9435.c134707888@nixpkgs.nixlore.dev>
In-Reply-To: <9435@nixpkgs.nixlore.dev>
References: <9435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9435#issuecomment-134707888
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's how PHP should be configured on Apache v2.4: http://wiki.apache.org/httpd/PHP-FPM

I think enabling PHP on the service should configure that instead of mod_php.
