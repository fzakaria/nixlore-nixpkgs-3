From: "jflanglois" <jflanglois@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] chromium: fix widevine
Date: Sat, 04 May 2019 17:36:10 +0000
Message-ID: <60833.c489348033@nixpkgs.nixlore.dev>
In-Reply-To: <60833@nixpkgs.nixlore.dev>
References: <60833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60833#issuecomment-489348033
X-GitHub-Login: jflanglois
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is not there a way to avoid building chromium twice (w/ and w/o widevine)?

Yeah I was wondering about this... That's part of where my question is coming from above, since in principle this is just adding a file to the chromium path.

I considered `symlinkJoin` as a possibility, but I wanted to prioritize a working fix first.

Edit: I'll actually try and give it a shot today.
