From: "sorki" <sorki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/installer: test full disk encryption with both luks formats
Date: Wed, 20 May 2020 07:18:06 +0000
Message-ID: <85154.c631286054@nixpkgs.nixlore.dev>
In-Reply-To: <85154@nixpkgs.nixlore.dev>
References: <85154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85154#issuecomment-631286054
X-GitHub-Login: sorki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Check result is deceptive, when you look at the logs there are no test runs. It actually makes sense as the installer tests are quite heavyweight and I have issues testing them all - commenting most of the tests works but maybe splitting them might be better? Also the test just hangs waiting for time-out so there's not much point in running it either.
