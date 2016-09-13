From: "dhess" <dhess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: db is broken on darwin on staging
Date: Tue, 13 Sep 2016 05:07:00 +0000
Message-ID: <18549.c246575287@nixpkgs.nixlore.dev>
In-Reply-To: <18549@nixpkgs.nixlore.dev>
References: <18549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18549#issuecomment-246575287
X-GitHub-Login: dhess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, yes, good point. According to http://clang.llvm.org/cxx_status.html clang has implemented full C++11 since clang 3.3, so it seems unlikely this is a C++11 issue.
