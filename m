From: "yorickvP" <yorickvP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asterisk: use fetchsvn for vendored library
Date: Thu, 23 Feb 2017 21:27:18 +0000
Message-ID: <23124.c282126513@nixpkgs.nixlore.dev>
In-Reply-To: <23124@nixpkgs.nixlore.dev>
References: <23124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23124#issuecomment-282126513
X-GitHub-Login: yorickvP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Excellent work!

I was planning on looking into this, my approach would have been to use the 'externals' thing I added. My (probably unfounded) concern now is that different asterisk versions will require different mp3 versions. If this is not a problem, then it looks good to me (but I haven't tested it).
