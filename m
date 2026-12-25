From: "alorans" <alorans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bisq1: 1.10.10 -> 1.10.13
Date: Fri, 25 Dec 2026 01:52:20 +0000
Message-ID: <594509.r6502992942@nixpkgs.nixlore.dev>
In-Reply-To: <594509@nixpkgs.nixlore.dev>
References: <594509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594509#pullrequestreview-6502992942
X-GitHub-Login: alorans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks very much for making this. I think you should change the jdk to not have the enableJavaFX override because currently it is vulnerable to java4shell.
