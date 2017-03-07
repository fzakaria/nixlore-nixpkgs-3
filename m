From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpfpm: eliminate build at evaluation time
Date: Tue, 07 Mar 2017 07:19:54 +0000
Message-ID: <23216.c284642034@nixpkgs.nixlore.dev>
In-Reply-To: <23216@nixpkgs.nixlore.dev>
References: <23216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23216#issuecomment-284642034
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This has broken php.ini customizations via `services.phpfpm.phpOptions` in 17.03
