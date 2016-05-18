From: "ragnard" <ragnard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bcc: init at git-2016-05-18
Date: Wed, 18 May 2016 10:07:58 +0000
Message-ID: <14479.c219982896@nixpkgs.nixlore.dev>
In-Reply-To: <14479@nixpkgs.nixlore.dev>
References: <14479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14479#issuecomment-219982896
X-GitHub-Login: ragnard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@obadz @pSub @dezgeg Picked this up today again and updated to latest bcc commit. IMO it is in a good enough state to merge. Need to work more with upstream to fix some things like the fs tools (ext4dist/ex4slower/...), mdflush segfaulting but most tools work and are useful. Thoughts?
