From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pump.io 2.1.1
Date: Fri, 10 Mar 2017 07:23:47 +0000
Message-ID: <23568.c285597124@nixpkgs.nixlore.dev>
In-Reply-To: <23568@nixpkgs.nixlore.dev>
References: <23568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23568#issuecomment-285597124
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @Mic92 I will add the 3.0 release to this PR. There are some config file changes for this version which I will need to test. To use pump.io, you need to run a database and configure `services.pumpio` in NixOS.
