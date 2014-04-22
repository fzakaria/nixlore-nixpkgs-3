From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireshark: add patch to lookup "dumpcap" in PATH
Date: Tue, 22 Apr 2014 19:37:48 +0000
Message-ID: <2237.c41084432@nixpkgs.nixlore.dev>
In-Reply-To: <2237@nixpkgs.nixlore.dev>
References: <2237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2237#issuecomment-41084432
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Applied to master in a70197a6536be79c2e9318332d9435e668954837. Also enabled building with libcap so that dumpcap drops as many privileges as possible: 27477f1fac7e9845dad55670e178d588548ac1c1.
