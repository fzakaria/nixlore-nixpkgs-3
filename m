From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mendeley: misc cleanup/fixes
Date: Thu, 04 Jan 2018 19:04:31 +0000
Message-ID: <33396.c355369509@nixpkgs.nixlore.dev>
In-Reply-To: <33396@nixpkgs.nixlore.dev>
References: <33396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33396#issuecomment-355369509
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No functionality issues that I'm aware of, although that seems... strange/unlikely/...wrong?

Anyway I'm testing a different fix currently that I'm optimistic about, will report back once I'm done recompiling all the things to confirm.  Thanks for pushing back on this [1].

[1] "Let's disable sandbox protections for a program intended to be fed large collections of internet-sourced documents" doesn't sound so good in retrospect :innocent: .
