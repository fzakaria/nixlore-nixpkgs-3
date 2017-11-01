From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_opendkim:_automated_key_generation_(no_manual_c?= =?utf-8?q?hanges_for_service_ini=E2=80=A6?=
Date: Wed, 01 Nov 2017 07:05:58 +0000
Message-ID: <29365.c341009572@nixpkgs.nixlore.dev>
In-Reply-To: <29365@nixpkgs.nixlore.dev>
References: <29365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29365#issuecomment-341009572
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @qknight, good stuff, useful.

I was previously managing my opendkim key file with NixOps keys, so this change breaks that.

I would suggest that the `keyFile` option is not an alias but instead triggers an assertion which explains that keys are now generated. Also it might be worth adding a short note to the release notes and backporting that also.
