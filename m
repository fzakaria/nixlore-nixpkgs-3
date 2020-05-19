From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yuzu: init at 482
Date: Tue, 19 May 2020 13:26:32 +0000
Message-ID: <84117.c630816974@nixpkgs.nixlore.dev>
In-Reply-To: <84117@nixpkgs.nixlore.dev>
References: <84117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84117#issuecomment-630816974
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sounds good, I'll update to that rev. I've also gotten [some errors](https://gist.github.com/IvarWithoutBones/ec576fe8a863949c4f023a635e7ecfb2) trying to compile the most recent commit, regarding QT's webkit and FMT which I'm not sure how to fix. The problems seem to have arrived with their switch to Conan, which a lot of people seem to be having issues with which I'm sure they'll fix in the coming weeks. However for now we can just use the rev from your NUR package in my opinion, as we indeed want to update in a few weeks when multicore gets added to mainline anyway.
