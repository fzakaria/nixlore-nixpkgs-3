From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: undeclared identifier '__inline_isnanl' on Darwin
Date: Fri, 25 Jan 2019 20:33:09 +0000
Message-ID: <54586.c457717586@nixpkgs.nixlore.dev>
In-Reply-To: <54586@nixpkgs.nixlore.dev>
References: <54586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54586#issuecomment-457717586
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We don't use the math.h from the SDK. We use the open source ones apple release which is called Libm. Unfortunately, they haven't made a release for Libm since 10.7.

https://openradar.appspot.com/12436495

https://news.ycombinator.com/item?id=8502968
