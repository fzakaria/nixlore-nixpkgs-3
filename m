From: "Ptival" <Ptival@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proofgeneral_HEAD: fix
Date: Thu, 25 May 2017 19:23:04 +0000
Message-ID: <25905.c304099999@nixpkgs.nixlore.dev>
In-Reply-To: <25905@nixpkgs.nixlore.dev>
References: <25905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25905#issuecomment-304099999
X-GitHub-Login: Ptival
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gebner woops, that was a bad oversight on my part!

I think we should probably keep the 4.4 around, in case HEAD ever breaks, it's good to have a more stable fallback no?

At least for now, let's revert the patch deletion. Should I:
- revert this commit, then submit a new commit that does the other fixes w/o removing the patch
or
- just make a new commit to restore the patch
?
