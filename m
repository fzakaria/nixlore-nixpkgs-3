From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.osquery: port to python
Date: Sun, 24 Nov 2019 21:41:12 +0000
Message-ID: <74073.c557930856@nixpkgs.nixlore.dev>
In-Reply-To: <74073@nixpkgs.nixlore.dev>
References: <74073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74073#issuecomment-557930856
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for bumping the test! Unfortunately, it seems `osquery` is broken since quite some time, so we can't really test this test actually works. I opened #74081 to remove osquery entirely, so we can probably close this PR.
