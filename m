From: "mpickering" <mpickering@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell package set configuration clean-up
Date: Mon, 08 Jan 2018 12:06:49 +0000
Message-ID: <33588.c355949681@nixpkgs.nixlore.dev>
In-Reply-To: <33588@nixpkgs.nixlore.dev>
References: <33588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33588#issuecomment-355949681
X-GitHub-Login: mpickering
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just reverted the change to `hspec-core`. The tests fail on `HEAD` but let's not worry about that for now.
