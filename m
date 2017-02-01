From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dbus service: use /etc/dbus-1 for configuration
Date: Wed, 01 Feb 2017 12:14:07 +0000
Message-ID: <22343.c276643131@nixpkgs.nixlore.dev>
In-Reply-To: <22343@nixpkgs.nixlore.dev>
References: <22343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22343#issuecomment-276643131
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It should be okay if done 16.09 -> 17.03 because 16.09 already had and used `/etc/dbus-1`. BTW current master would break that (it uses `/run/current-system/dbus` instead).
