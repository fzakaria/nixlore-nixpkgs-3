From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-vconsole-setup.service seems to get started after every switch
Date: Fri, 24 Feb 2017 17:20:15 +0000
Message-ID: <23118.c282349410@nixpkgs.nixlore.dev>
In-Reply-To: <23118@nixpkgs.nixlore.dev>
References: <23118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23118#issuecomment-282349410
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Inactive -- it shouldn't be active as it's a oneshot service without `RemainOnExit = true`. BTW it's double strange that I can't reproduce that on a physical machine. FWIW I'm on 183eeb3c0fdac8de3146aedaa6028b474f96db6f.
