From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackage.pycassa: init at 1.11.2
Date: Wed, 15 Mar 2017 16:51:17 +0000
Message-ID: <23920.c286805892@nixpkgs.nixlore.dev>
In-Reply-To: <23920@nixpkgs.nixlore.dev>
References: <23920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23920#issuecomment-286805892
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I commented why doCheck = false.
And since pycassa doens't support python3, I disabled it.
