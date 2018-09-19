From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 18.09 Zero Hydra Failures
Date: Wed, 19 Sep 2018 10:31:06 +0000
Message-ID: <45960.c422747605@nixpkgs.nixlore.dev>
In-Reply-To: <45960@nixpkgs.nixlore.dev>
References: <45960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45960#issuecomment-422747605
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't expect large transient failures on mac anymore &ndash; those would probably be visible as jumps on large rebuilds.  Looking at Hydra numbers, during this ZHF, aarch64 has seen lots of improvements, whereas darwin didn't improve much.  (can't say _why_)
