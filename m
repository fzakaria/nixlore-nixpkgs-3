From: "blueberry" <blueberry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: transmission service broke after 15.09 -> 16.03 upgrade
Date: Mon, 23 May 2016 06:17:04 +0000
Message-ID: <15361.c220895630@nixpkgs.nixlore.dev>
In-Reply-To: <15361@nixpkgs.nixlore.dev>
References: <15361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15361#issuecomment-220895630
X-GitHub-Login: blueberry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just want to confirm that, in my case, re-owning (`sudo chown -P transmission:transmission /var/lib/transmission`) helped.
