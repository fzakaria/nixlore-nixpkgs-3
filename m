From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: disable failing test on darwin
Date: Wed, 20 Nov 2019 23:35:55 +0000
Message-ID: <73826.r320549038@nixpkgs.nixlore.dev>
In-Reply-To: <73826@nixpkgs.nixlore.dev>
References: <73826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73826#pullrequestreview-320549038
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not ecstatic about disabling tests on Darwin without having an issue open to fix the tests properly.

After all, even though the tested behavior seems to be a rare cornercase, it's still something that no longer behaves the way it should.
