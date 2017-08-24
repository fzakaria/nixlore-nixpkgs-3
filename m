From: "mguentner" <mguentner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpython: include test.support and test.regrtest
Date: Thu, 24 Aug 2017 16:36:52 +0000
Message-ID: <28540.c324689330@nixpkgs.nixlore.dev>
In-Reply-To: <28540@nixpkgs.nixlore.dev>
References: <28540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28540#issuecomment-324689330
X-GitHub-Login: mguentner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My understanding (from the twitter feed) is that some third party software uses these packages (ignoring the quoted note) to test its functionality. `test.{support, regrtest}` are available on other distributions but not in `nixpkgs`.
Now, the other parts of the test suite test internal parts of python, I don't see any reason to included that.
However including the part that is used to write the tests makes sense to me.
