From: "B4dM4n" <B4dM4n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] h11: add pytest5 compatability
Date: Tue, 03 Sep 2019 19:38:31 +0000
Message-ID: <67896.c527607751@nixpkgs.nixlore.dev>
In-Reply-To: <67896@nixpkgs.nixlore.dev>
References: <67896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67896#issuecomment-527607751
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`mitmproxy` is also affected by the pytest5 issue. Many of the TCP related tests hang or fail.

I also created a patch for it:

https://github.com/NixOS/nixpkgs/compare/master...B4dM4n:mitmproxy-pytest5
