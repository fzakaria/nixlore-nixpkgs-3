From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lgogdownloader: fix build
Date: Wed, 18 Dec 2019 13:58:53 +0000
Message-ID: <75862.c567042770@nixpkgs.nixlore.dev>
In-Reply-To: <75862@nixpkgs.nixlore.dev>
References: <75862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75862#issuecomment-567042770
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

maybe sthg to report upstream 

```
Testing MemberTemplateIs/BehavesSameAsNamedIs: OK
* Detail of EscapeSequenceTest/writeEscapeSequence test failure:
/build/source/src/test_lib_json/main.cpp(3370): expected == result
  Expected: '["\"","\\","\b","\f","\n","\r","\t","\u0278","\ud852\udf62"]
  '
  Actual  : '["\"","\\","\b","\f","\n","\r","\t","ɸ","𤭢"]
  '
101/102 tests passed (1 failure(s))
make[2]: *** [src/test_lib_json/CMakeFiles/jsoncpp_test.dir/build.make:117: src/test_lib_json
```
