From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gitlab module unsafe path transition after upgrade to 19.09
Date: Tue, 17 Sep 2019 18:54:22 +0000
Message-ID: <68972.c532354395@nixpkgs.nixlore.dev>
In-Reply-To: <68972@nixpkgs.nixlore.dev>
References: <68972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68972#issuecomment-532354395
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, could you please run `stat /var/www` and `stat /var/www/gitlab`, and post the results?
