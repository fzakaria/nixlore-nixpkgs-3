From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Monitors do not wake up from sleep with nouveau and kernels 4.9 and 4.10
Date: Fri, 03 Mar 2017 15:36:05 +0000
Message-ID: <23384.c283985897@nixpkgs.nixlore.dev>
In-Reply-To: <23384@nixpkgs.nixlore.dev>
References: <23384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23384#issuecomment-283985897
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1) Does the hang happen with 4.9 (or any other version) as well?

2) What hardware do you have? I ask both for the general information and because if you /happen/ to have the new XPS15 there's a problem that looks a fair bit like this (hanging when resuming from suspend) that needs to be fixed with a kernel parameter (or a patch). Probably not related but thought I'd mention it JIC :).
