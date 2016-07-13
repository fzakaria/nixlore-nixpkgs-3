From: "edwtjo" <edwtjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] android-studio: repackage in an FHS environment
Date: Wed, 13 Jul 2016 12:01:25 +0000
Message-ID: <16752.c232334569@nixpkgs.nixlore.dev>
In-Reply-To: <16752@nixpkgs.nixlore.dev>
References: <16752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16752#issuecomment-232334569
X-GitHub-Login: edwtjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bjornfor I refer to my comment a year ago https://github.com/NixOS/nixpkgs/issues/8650#issuecomment-118617574 that I'm in favour of removing ANDROID_HOME from the wrapper. So far no one using android-studio has done so but it seems like it is the most appropriate change to get studio into a workable state, well that and passing oraclejdk.
