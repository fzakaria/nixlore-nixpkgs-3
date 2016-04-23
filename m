From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] CD/DVD writing improvements
Date: Sat, 23 Apr 2016 00:48:43 +0000
Message-ID: <14871.c213637677@nixpkgs.nixlore.dev>
In-Reply-To: <14871@nixpkgs.nixlore.dev>
References: <14871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14871#issuecomment-213637677
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update: unfortunately, `libburn` is not a full replacement because it lacks tools to make CD images. Even when paired with `cdrkit` there's still no `cdda2wav`, so one may want to choose `cdrtools` instead. I'll try the wrapper approach.

EDIT: By "make CD images" I meant "save a copy of physical CD to an image".
