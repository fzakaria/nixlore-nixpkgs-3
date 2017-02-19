From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vulkan-loader: fix search paths in suid processes
Date: Sun, 19 Feb 2017 22:08:20 +0000
Message-ID: <23003.c280953436@nixpkgs.nixlore.dev>
In-Reply-To: <23003@nixpkgs.nixlore.dev>
References: <23003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23003#issuecomment-280953436
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are still standard well-known paths like `/etc/vulkan/icd.d` and `/usr/share/vulkan/icd.d` that would be examined so usual distributions are fine -- I don't think _de facto_ much distributions will rely on XDG paths for this. Anyway, NixOS and non-NixOS are undistinguishable in nixpkgs.
