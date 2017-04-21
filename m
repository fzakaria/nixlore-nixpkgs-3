From: "alexandergall" <alexandergall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] cloud-init: 0.7.6 -> 0.7.9 + module improvements
Date: Fri, 21 Apr 2017 13:26:20 +0000
Message-ID: <23024.c296189977@nixpkgs.nixlore.dev>
In-Reply-To: <23024@nixpkgs.nixlore.dev>
References: <23024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23024#issuecomment-296189977
X-GitHub-Login: alexandergall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`growpart` runs into at least one of the problems I've fixed in my build rules, i.e. it doesn't find `gnused` in its search path. I also had to fix up the reference to `awk`. And maybe you should check whether `cloud-utils-0.29` has the two patches applied to make it work with `sfdisk` and `partx`.
