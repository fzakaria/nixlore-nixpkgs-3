From: "Twey" <Twey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] toml: init at 0.9.4
Date: Tue, 20 Mar 2018 22:04:12 +0000
Message-ID: <37469.c374772887@nixpkgs.nixlore.dev>
In-Reply-To: <37469@nixpkgs.nixlore.dev>
References: <37469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37469#issuecomment-374772887
X-GitHub-Login: Twey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks!

There is a test suite but it's not very Nix-friendly.  I've disabled it for the time being.  Maybe we could add separate packages for `tox` and `toml-test` and make a tester that runs it that way.
