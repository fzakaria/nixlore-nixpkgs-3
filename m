From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] cloud-hypervisor: fix GHSA-v7p5-939x-236r (CVE-2026-149223)
Date: Mon, 21 Dec 2026 18:32:13 +0000
Message-ID: <605351.c7922498616@nixpkgs.nixlore.dev>
In-Reply-To: <605351@nixpkgs.nixlore.dev>
References: <605351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605351#issuecomment-7922498616
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221183213.ez5eEryvahBu_1HraDYUk0AfW6rgBqVRz2KaMuSnKpk@z>

We opted not to do this backport because 1) it's a breaking change and 2) 26.05 goes out of support 10 days from now. Users should upgrade to 26.11 instead of us breaking them in the last 10 days of support.
