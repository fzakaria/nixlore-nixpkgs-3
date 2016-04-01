From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] r8168: init at 8.041.01
Date: Fri, 01 Apr 2016 15:05:38 +0000
Message-ID: <14274.c204431459@nixpkgs.nixlore.dev>
In-Reply-To: <14274@nixpkgs.nixlore.dev>
References: <14274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14274#issuecomment-204431459
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sheenobu have you had the opportunity to test kernel v4.5? I'm unsure when 4.5 will become the default, so I think including a more recent version of the driver makes sense in the interim, if it is semi-broken in older kernel versions.
