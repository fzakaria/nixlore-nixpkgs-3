From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] picolisp, ccl and sbcl improvements
Date: Tue, 29 Sep 2015 08:29:46 +0000
Message-ID: <10104.c143985360@nixpkgs.nixlore.dev>
In-Reply-To: <10104@nixpkgs.nixlore.dev>
References: <10104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10104#issuecomment-143985360
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

the changes wont get through travis:

---

; compiling (DEFUN ALGORD ...)
; compiling (DEFUN PSIMP ...)

The log length has exceeded the limit of 4 Megabytes (this usually means that test suite is raising the same exception over and over).

## The build has been terminated.

Could somebody please commit this?  Or how should I work around that travis show-stopper?

Thank you,

Tomas
