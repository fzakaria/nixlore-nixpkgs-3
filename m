From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ums 5.4.0 -> 6.2.2
Date: Sat, 09 Apr 2016 16:14:50 +0000
Message-ID: <14555.c207814166@nixpkgs.nixlore.dev>
In-Reply-To: <14555@nixpkgs.nixlore.dev>
References: <14555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14555#issuecomment-207814166
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've seen that error before, I wonder if it's a bug in patchelf or if the binary is just malformed somehow? `Assertion 'shstrtabIndex < shdrs.size()' failed` suggests to me that it's the latter.
