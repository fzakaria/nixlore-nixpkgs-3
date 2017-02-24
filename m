From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-vconsole-setup.service seems to get started after every switch
Date: Fri, 24 Feb 2017 16:29:18 +0000
Message-ID: <23118.c282336057@nixpkgs.nixlore.dev>
In-Reply-To: <23118@nixpkgs.nixlore.dev>
References: <23118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23118#issuecomment-282336057
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, not sure why it's started each time then -- it's a oneshot unit that surely hasn't changed between switches. May be a bug in `switch-to-configuration.pl`.
