From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enable tests for wxPython40
Date: Mon, 16 Dec 2019 22:24:52 +0000
Message-ID: <75759.c566273695@nixpkgs.nixlore.dev>
In-Reply-To: <75759@nixpkgs.nixlore.dev>
References: <75759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75759#issuecomment-566273695
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't remember a lot of details, probably look at the thread from this point https://github.com/NixOS/nixpkgs/pull/64047#issuecomment-516100572

I was building without `doCheck = false` and I think the problem was some tests were hanging due to reasons described in the thread (?, or possibly not). I asked upstream about it in https://github.com/wxWidgets/Phoenix/issues/1316 .
I think the next step would be to enable all tests, and disable the failing tests.

After that we can start figuring out how to fix the failing tests.
