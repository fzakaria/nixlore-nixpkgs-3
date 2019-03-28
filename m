From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] khal: 0.9.10 -> 0.10.0
Date: Thu, 28 Mar 2019 11:41:50 +0000
Message-ID: <58324.c477560461@nixpkgs.nixlore.dev>
In-Reply-To: <58324@nixpkgs.nixlore.dev>
References: <58324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58324#issuecomment-477560461
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Release notes mention 'only dateutil < 2.7 is supported', which may be a problem as ours is currently 2.8.

I don't know where that remark comes from.  Upstream even has travis tests with the latest dateutil.  I'm fine with using dateutil 2.8 as long as khal works.

> enable tests (pass!)

They are broken on aarch64.
