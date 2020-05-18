From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/5]_[20.03]_ansible:_v2.9.2_=E2=86=92_v2.9.9,_v2.8.?= =?utf-8?q?11_=E2=86=92_v2.8.12,_v2.7.17_=E2=86=92_v2.7.18,_mark_v2.6_as_i?= =?utf-8?q?nsecure?=
Date: Mon, 18 May 2020 09:53:06 +0000
Message-ID: <88038.r413441626@nixpkgs.nixlore.dev>
In-Reply-To: <88038@nixpkgs.nixlore.dev>
References: <88038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88038#pullrequestreview-413441626
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks for doing this @mweinelt!

The bump to 2.9.9 misses the `cherry-picked from` information. Can you repush this?

Regarding the insecure notice, that's a somewhat known issue, I'd consider it out of scope for this PR - and 2.6 was dropped on master anyway to to it being EOL.
