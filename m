From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add Nixpkgs support for Dhall
Date: Sun, 16 Feb 2020 22:10:53 +0000
Message-ID: <79900.r359432109@nixpkgs.nixlore.dev>
In-Reply-To: <79900@nixpkgs.nixlore.dev>
References: <79900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79900#pullrequestreview-359432109
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I haven’t done a full review, but it looks to me like this was mostly inspired by the `haskellPackages` code, which is a horribly clunky thing in my opinion. I’d advise to keep it more simplistic.
