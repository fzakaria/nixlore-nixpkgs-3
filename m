From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] endless sky: init at 0.9.4
Date: Sun, 11 Dec 2016 10:24:27 +0000
Message-ID: <21010.c266274168@nixpkgs.nixlore.dev>
In-Reply-To: <21010@nixpkgs.nixlore.dev>
References: <21010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21010#issuecomment-266274168
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe I'll replace `mesaPlatforms` by something else in future, prehaps even along with avoiding direct use of the `mesa*` bindings altogether. Typically packages don't really want "mesa"; they want `libGL` and friends, which has nothing really to do with mesa e.g. on darwin.
