From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sssd: init at 1.14.2
Date: Wed, 14 Dec 2016 17:20:25 +0000
Message-ID: <21150.c267096106@nixpkgs.nixlore.dev>
In-Reply-To: <21150@nixpkgs.nixlore.dev>
References: <21150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21150#issuecomment-267096106
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ideally the first, but I'm not sure at all about compatibility. I can't found any claims or guarantees. On the contrary, I found that nss-myhostname [has an update for new glibc NSS interfaces](http://0pointer.de/lennart/projects/nss-myhostname/). I think we may want to ask around in [libc-help](https://www.gnu.org/software/libc/involved.html) about whether there are any de jure/de facto (historical) guarantees. Can you ask them and cc me (e-mail is in my profile)?
