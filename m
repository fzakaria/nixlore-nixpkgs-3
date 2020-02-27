From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Composer needs more ram
Date: Thu, 27 Feb 2020 16:19:14 +0000
Message-ID: <73816.c592045868@nixpkgs.nixlore.dev>
In-Reply-To: <73816@nixpkgs.nixlore.dev>
References: <73816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73816#issuecomment-592045868
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would you mind taking a look at #79377? With this change it would be relatively easy to provide php-packages with different settings (like more allowed RAM).

A quickfix would be to run `COMPOSER_MEMORY_LIMIT=-1 composer install`.
