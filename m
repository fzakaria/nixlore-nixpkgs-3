From: "falsifian" <falsifian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Installing nixpkgs.ccl does not give me a ccl binary
Date: Thu, 29 Jun 2017 03:59:31 +0000
Message-ID: <26934.c311856291@nixpkgs.nixlore.dev>
In-Reply-To: <26934@nixpkgs.nixlore.dev>
References: <26934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26934#issuecomment-311856291
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @tohl,

If you want to send the patch via Github's standard mechanism, you're almost there. There are just two more things you need to do:
* Make a new branch pointing to your commit.
* Use Github's UI to make a pull request to merge your branch into the NixOS master branch.

You can verify that it's worked by checking https://github.com/NixOS/nixpkgs/pulls --- your pull request will be listed there.

We do also accept patches via the mailing list, but since you seem happy to use Github let's see if we can make it work here.
