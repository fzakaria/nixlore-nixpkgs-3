From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coccinelle: 1.0.0-r23 -> 1.0.6
Date: Sat, 04 Mar 2017 17:54:58 +0000
Message-ID: <23460.c284168491@nixpkgs.nixlore.dev>
In-Reply-To: <23460@nixpkgs.nixlore.dev>
References: <23460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23460#issuecomment-284168491
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @vbgl I've updated with your suggestions.  I also dropped the generation of the python wrappers as AFAICT they aren't needed any longer? As mentioned in the commit the wrapper was added (with doubt shortly thereafter) in 2012 so it seems likely this is indeed no longer needed.  Even so, any thoughts on the matter are appreciated (I'm not sure how to test the python bits other than poking at 'pycocci') and please re-test on Darwin when you get a chance.
