From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl: 7.53.0 -> 7.53.1 (staging)
Date: Sat, 25 Feb 2017 14:07:16 +0000
Message-ID: <23171.c282486081@nixpkgs.nixlore.dev>
In-Reply-To: <23171@nixpkgs.nixlore.dev>
References: <23171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23171#issuecomment-282486081
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This depends on `findutils`, which seems to be broken in `staging`(?) Its build tries to create `/var`, which is not permitted. Since the build works for me on master, I think `staging` just needs a merge from `master`.
