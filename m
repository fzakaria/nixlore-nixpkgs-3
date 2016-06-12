From: "mbakke" <mbakke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Allow spaces in variables set through makeWrapperArgs
Date: Sun, 12 Jun 2016 15:43:00 +0000
Message-ID: <14753.c225444237@nixpkgs.nixlore.dev>
In-Reply-To: <14753@nixpkgs.nixlore.dev>
References: <14753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14753#issuecomment-225444237
X-GitHub-Login: mbakke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat Running the tests now on a remote VM without nested VMX, so it's fairly slow. But so far so good. I had to remove double quotes from the test wrapper as expected, and did a cursory grep across the tree for the same problem.

Will check on it later today. See https://github.com/mbakke/nixpkgs/commits/staging for the fixes.
