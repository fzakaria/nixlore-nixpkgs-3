From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.m3u8: init at 0.5.2
Date: Tue, 26 Nov 2019 21:40:29 +0000
Message-ID: <74110.c558828848@nixpkgs.nixlore.dev>
In-Reply-To: <74110@nixpkgs.nixlore.dev>
References: <74110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74110#issuecomment-558828848
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's some tests such as https://github.com/globocom/m3u8/blob/master/tests/test_parser.py which seem to be unit tests. 

It doesn't have to be full integration tests, but tests are useful to ensure that the application still works in most use cases.
