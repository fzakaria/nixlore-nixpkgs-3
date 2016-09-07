From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Zero Hydra Failures for 16.09
Date: Wed, 07 Sep 2016 12:27:26 +0000
Message-ID: <18209.c245264596@nixpkgs.nixlore.dev>
In-Reply-To: <18209@nixpkgs.nixlore.dev>
References: <18209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18209#issuecomment-245264596
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Somehow the `i686` build is broken again on master (after building successfully once) due to a dependency (`belle-sip`) not building anymore, not sure if release 16.09 is also affected :disappointed: 

I think the situation on `master` is the following: after a small update
just to fix build I managed to finish a larger update of linphone with
all its dependencies to the true latest version.

Fresh `linphone` does build locally for me on `i686` and `x86_64`, so  
I think that Hydra has a transient failure.
