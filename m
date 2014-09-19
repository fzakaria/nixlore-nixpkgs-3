From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl: Update to 7.38.0. (Fixes two CVEs.)
Date: Fri, 19 Sep 2014 10:03:13 +0000
Message-ID: <4161.c56158933@nixpkgs.nixlore.dev>
In-Reply-To: <4161@nixpkgs.nixlore.dev>
References: <4161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4161#issuecomment-56158933
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pushed to master. I think the rebuild amount after curl update isn't too high, as it is little used by library packages.

I don't know what to do about 14.04. There are quite a bunch of mass-rebuild security updates that are mostly in master already but missing in the release branch. Hydra is permanently overloaded the past month or two.
