From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] udev service: restart on rules change
Date: Wed, 03 Feb 2016 13:00:30 +0000
Message-ID: <12797.c179215554@nixpkgs.nixlore.dev>
In-Reply-To: <12797@nixpkgs.nixlore.dev>
References: <12797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12797#issuecomment-179215554
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The latter should suffice, I just don't know how to do this on switch. BTW, we have many cases of services where a `systemctl reload` is enough when only configuration is updated, but we don't use this at all now.
