From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.fpylll: fix arch tests
Date: Mon, 16 Dec 2019 22:01:45 +0000
Message-ID: <75796.c566264242@nixpkgs.nixlore.dev>
In-Reply-To: <75796@nixpkgs.nixlore.dev>
References: <75796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75796#issuecomment-566264242
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Most of the time, I find that doc tests are more integration-like or demonstrate some scenario, which don't usually jive well with sandbox environments.

Besides, the point of the tests are demonstrate the package works correctly, and the failing tests from the comment show that they are being overly specific about floating point percision and other minor details.
