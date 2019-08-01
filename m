From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fractal: 4.0.0 -> 4.2.0
Date: Thu, 01 Aug 2019 19:13:11 +0000
Message-ID: <65610.c517420168@nixpkgs.nixlore.dev>
In-Reply-To: <65610@nixpkgs.nixlore.dev>
References: <65610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65610#issuecomment-517420168
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If it works for you I say ship it, works for me :). Does your 2nd commit need fetching/applying or do we just do that ourselves directly?

Didn't seem to work.

> Couldn't get https://gitlab.gnome.org/GNOME/fractal/merge_requests/447 to apply though so we still manually chmod.

Would that be like binary data need to be applied with `git apply` instead of `patch`?
Probably not worth the effort since it's just one file we needed.
