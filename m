From: "apeschar" <apeschar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.PyLD: init at 0.7.2
Date: Thu, 04 May 2017 18:21:45 +0000
Message-ID: <25486.c299268381@nixpkgs.nixlore.dev>
In-Reply-To: <25486@nixpkgs.nixlore.dev>
References: <25486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25486#issuecomment-299268381
X-GitHub-Login: apeschar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, I'm learning.

First of all, I now tested _with_ sandboxing. Works. (On all three interpreters.)

Regarding the tests:

The testcases are not included in the release archive, so we need to pull from GitHub, and also get two additional repos that contain the actual test data. (It's an official corpus with example inputs and outputs.)

When that is done, it turns out that the library fails a lot of test cases. In order to have some test coverage without having to dive into the library itself, I've set a minimum for the count of passed tests. That's something, at least.

What do you think?
