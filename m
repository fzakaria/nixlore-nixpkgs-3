From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python: packages require newer setuptools because of environment markers
Date: Sat, 23 Jan 2016 16:01:39 +0000
Message-ID: <12565.c174196194@nixpkgs.nixlore.dev>
In-Reply-To: <12565@nixpkgs.nixlore.dev>
References: <12565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12565#issuecomment-174196194
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar It would seem like it. We have a lot of packages that actually do have tests, but we simply do not invoke the test runner correctly. Many of those packages fail with really vague errors.
