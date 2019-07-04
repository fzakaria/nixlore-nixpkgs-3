From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.seekpath: mark as broken
Date: Thu, 04 Jul 2019 06:53:10 +0000
Message-ID: <64279.c508362750@nixpkgs.nixlore.dev>
In-Reply-To: <64279@nixpkgs.nixlore.dev>
References: <64279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64279#issuecomment-508362750
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We typically don't mark it broken in case a test fails. When we can't fix it we just skip it. Yes, there's a risk, but since test coverage is hardly ever 100% that risk is always present.
