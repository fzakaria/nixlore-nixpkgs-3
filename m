From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cquery: 2018-08-08 -> 2018-10-14 (llvm6 -> llvm7)
Date: Tue, 16 Oct 2018 22:34:36 +0000
Message-ID: <48580.c430424782@nixpkgs.nixlore.dev>
In-Reply-To: <48580@nixpkgs.nixlore.dev>
References: <48580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48580#issuecomment-430424782
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

darwin failure looks like a transient networking issue, try again:
@GrahamcOfBorg build cquery
