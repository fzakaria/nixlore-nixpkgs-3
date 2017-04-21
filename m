From: "phile314" <phile314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] cloud-init: 0.7.6 -> 0.7.9 + module improvements
Date: Fri, 21 Apr 2017 11:08:24 +0000
Message-ID: <23024.c296163333@nixpkgs.nixlore.dev>
In-Reply-To: <23024@nixpkgs.nixlore.dev>
References: <23024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23024#issuecomment-296163333
X-GitHub-Login: phile314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `growpart` support should now work, but is untested as there is no nixos test case for it and I don't have any other test VMs at hand right now. But I tested that cloud-init itself still works, so it doesn't do any harm.

I think this PR should be merged as-is, the hostname problem can be solved in a separate PR. It's broken with the current cloud-init package in NixOS too anyway, so there is no regression here, only improvements.
