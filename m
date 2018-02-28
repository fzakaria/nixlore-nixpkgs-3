From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Help welcome (but not required) for finishing LibreOffice 6.0 update or improving LO package
Date: Wed, 28 Feb 2018 16:51:01 +0000
Message-ID: <36111.c369303883@nixpkgs.nixlore.dev>
In-Reply-To: <36111@nixpkgs.nixlore.dev>
References: <36111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36111#issuecomment-369303883
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update: 
* good: added required fonts, new rendering test failures stopped coming up — see #36116 for a discussion of a better long-term solution
* bad: a test failure `SwUiWriterTest::testTdf115013` seems to be failing in a correctness-related way, which I don't like and I am not sure if it is a good idea to comment out _this_ test (unlike rendering).
