From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Rework grsecurity support
Date: Fri, 10 Jun 2016 16:44:10 +0000
Message-ID: <16107.c225234212@nixpkgs.nixlore.dev>
In-Reply-To: <16107@nixpkgs.nixlore.dev>
References: <16107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16107#issuecomment-225234212
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@copumpkin as a stop-gap solution, I'll probably add a kernel package (but not package set) corresponding to server+security+xen. It'll be untested but ought to alleviate some of the pain.
