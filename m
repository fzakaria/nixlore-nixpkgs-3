From: "ThomasMader" <ThomasMader@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Init ldc at 1.3.0, fix bootstrap dmd build, fix dtools test, run dmd-testsuite in checkPhase and fix Foundation framework
Date: Mon, 28 Aug 2017 13:37:01 +0000
Message-ID: <28635.c325355288@nixpkgs.nixlore.dev>
In-Reply-To: <28635@nixpkgs.nixlore.dev>
References: <28635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28635#issuecomment-325355288
X-GitHub-Login: ThomasMader
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 Do you happen to know what to do about the timeout on Travis?

The checkPhases happen to be very long now but they are producing regular output to stdout and I haven't witnessed a stall for multiple minutes on my machines.
