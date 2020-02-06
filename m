From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixosTests: Reraise exceptions in subtests so they stop the test
Date: Thu, 06 Feb 2020 12:03:21 +0000
Message-ID: <79328.c582873940@nixpkgs.nixlore.dev>
In-Reply-To: <79328@nixpkgs.nixlore.dev>
References: <79328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79328#issuecomment-582873940
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree that a lot of tests currenly assume B.

I'm just hesitant introducing semantic changes with both python and perl driver around, so would really feel better if we pick this up when the perl driver isn't around anymore.
