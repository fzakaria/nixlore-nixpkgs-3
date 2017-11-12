From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lkl: 2017-10-18 -> 2017-11-10, make-disk-image: do not fake time for cptofs
Date: Sun, 12 Nov 2017 19:00:20 +0000
Message-ID: <31537.c343758873@nixpkgs.nixlore.dev>
In-Reply-To: <31537@nixpkgs.nixlore.dev>
References: <31537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31537#issuecomment-343758873
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I cherry-picked this to 17.09 because the faketime was apparently breaking the OVA build. Really strange.
