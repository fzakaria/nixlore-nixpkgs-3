From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kronometer: name -> pname, version
Date: Tue, 20 Aug 2019 04:51:12 +0000
Message-ID: <66935.c522851961@nixpkgs.nixlore.dev>
In-Reply-To: <66935@nixpkgs.nixlore.dev>
References: <66935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66935#issuecomment-522851961
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  should go into staging with the other kde changes.

I can see how that works organizationally, but it doesn't appear to change anything in staging.
Does it need to be built in staging to check for regressions? And even then, master gets merged into staging so we'll see it newly failing.
