From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.parsedatetime: update
Date: Sat, 17 Dec 2016 12:42:09 +0000
Message-ID: <21156.c267760760@nixpkgs.nixlore.dev>
In-Reply-To: <21156@nixpkgs.nixlore.dev>
References: <21156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21156#issuecomment-267760760
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let's not disable tests because one test fails but solve it in a better way. 

First of all, is the test failure correct? What does upstream say about it? Is there a fix for it?
If this road doesn't work out we can disable individual tests, with the exact method depending on the test runner.
