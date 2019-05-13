From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coreutils: fix musl cross compilation
Date: Mon, 13 May 2019 09:04:55 +0000
Message-ID: <61250.c491739791@nixpkgs.nixlore.dev>
In-Reply-To: <61250@nixpkgs.nixlore.dev>
References: <61250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61250#issuecomment-491739791
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran your command on 59a733edae6c08ec88d007a0ebcdcdb8f906e3ff (don't think the commits that came afterwards would change anything):
```
============================================================================
Testsuite summary for GNU coreutils 8.31
============================================================================
# TOTAL: 332
# PASS:  297
# SKIP:  35
# XFAIL: 0
# FAIL:  0
# XPASS: 0
# ERROR: 0
============================================================================
```
The test that fails for you does not show up at all for me.
