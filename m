From: "kamilchm" <kamilchm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesos: 1.0.1 -> 1.1.0
Date: Wed, 28 Dec 2016 21:30:27 +0000
Message-ID: <21416.c269543893@nixpkgs.nixlore.dev>
In-Reply-To: <21416@nixpkgs.nixlore.dev>
References: <21416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21416#issuecomment-269543893
X-GitHub-Login: kamilchm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It reminds me my confusion about `tar` and `gzip` https://github.com/NixOS/nixpkgs/issues/13783#issuecomment-252898322 which led me to https://github.com/NixOS/nixpkgs/pull/19825/files#diff-240e08313b497d1d9110d6eb6b416e0eR49
I don't know how to decide what is the smallest usable dependency set to fulfill basic mesos use cases?
What are the drawbacks of modifying `$PATH` with wrapper?
