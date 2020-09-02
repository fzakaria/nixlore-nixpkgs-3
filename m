From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: limesurvey: file upload fails
Date: Wed, 02 Sep 2020 00:51:54 +0000
Message-ID: <86087.c685212881@nixpkgs.nixlore.dev>
In-Reply-To: <86087@nixpkgs.nixlore.dev>
References: <86087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86087#issuecomment-685212881
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The easiest and quickest course of action may be to configure a NixOS server with `nginx`, `php-fpm`, and `mariadb` then imperatively install `limesurvey` as a regular `php` web application - if you're under time constraints.
