From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update pykms to 20190611, adapt pykms service
Date: Thu, 16 Apr 2020 09:24:57 +0000
Message-ID: <80363.c614527959@nixpkgs.nixlore.dev>
In-Reply-To: <80363@nixpkgs.nixlore.dev>
References: <80363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80363#issuecomment-614527959
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't think 08f6831 is applicable:

It touched the file so you would need to adapt the changes from there in the cherry-pick.

I'm with @flokli on not deprecating something in a release version - that's not going to fly.

Any chance you can wait for 20.03?
