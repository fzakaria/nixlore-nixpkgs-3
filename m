From: "clefru" <clefru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pycurl: fix darwin build
Date: Thu, 22 Mar 2018 09:21:46 +0000
Message-ID: <37347.c375230186@nixpkgs.nixlore.dev>
In-Reply-To: <37347@nixpkgs.nixlore.dev>
References: <37347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37347#issuecomment-375230186
X-GitHub-Login: clefru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@knedlsepp I found the tests to be flaky (in 7.19.5.1 and 7.43.0.1). https://github.com/NixOS/nixpkgs/pull/37614 marks them as flaky and doesn't cause a build failure.
