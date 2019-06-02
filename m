From: "FPtje" <FPtje@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wordpress: create module to replace the httpd subservice
Date: Sun, 02 Jun 2019 12:13:30 +0000
Message-ID: <62175.c498025744@nixpkgs.nixlore.dev>
In-Reply-To: <62175@nixpkgs.nixlore.dev>
References: <62175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62175#issuecomment-498025744
X-GitHub-Login: FPtje
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ironically, it's the containers for our test cases that use multiple sites. Our production systems at this moment would not be affected by such limitation.

Regardless I would argue that it's a very common use case indeed. One that NixOS supports now and one that is quite easily supported on [other distributions](https://websiteforstudents.com/running-multiple-wordpress-sites-on-ubuntu-16-04-lts-with-apache2-mariadb-and-php-7-1-support/). The majority of web modules may not support running multiple sites, but is that a conscious decision? I know specifically with Wordpress there is very much a valid use case for running multiple sites. You can have different markets for different countries, running different websites with different content on `www.YourCompany.<Country code>`. Officially demanding the use of containers for such use cases seems remiss.
