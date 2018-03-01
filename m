From: "leenaars" <leenaars@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] searx: 0.13.1 -> 0.14.0
Date: Thu, 01 Mar 2018 20:49:38 +0000
Message-ID: <36132.c369726179@nixpkgs.nixlore.dev>
In-Reply-To: <36132@nixpkgs.nixlore.dev>
References: <36132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36132#issuecomment-369726179
X-GitHub-Login: leenaars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did. That breaks the build. So that test has another (longer standing) issue, not related to the issue now fixed. 

I will report upstream. However, this does not prevent the improved Searx in nixpkgs, I presume. Because it actually works beautifully, it is that particular test (which is one of many tests) that is broken somehow upstream...

So the closure should stay as is, and should be ready for merge.
