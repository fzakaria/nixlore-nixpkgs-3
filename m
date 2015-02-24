From: "eduarrrd" <eduarrrd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Mesa updates! 10.2.9 -> 10.4.4
Date: Tue, 24 Feb 2015 04:16:21 +0000
Message-ID: <6367.c75696920@nixpkgs.nixlore.dev>
In-Reply-To: <6367@nixpkgs.nixlore.dev>
References: <6367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6367#issuecomment-75696920
X-GitHub-Login: eduarrrd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @vcunat for fixing this up!

As for the check, I couldn't find the thread :-/. The problem it comes down is that all tests pass but `src/glsl/tests/lower_jumps/create_test_cases.py` pass. The type of error seemed to be tool related from what I remember. I'll keep watch on this and see how to fix it once I find some time.
