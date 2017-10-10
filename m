From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xcrun from xcbuild doesn't -find things
Date: Tue, 10 Oct 2017 05:48:46 +0000
Message-ID: <30269.c335367711@nixpkgs.nixlore.dev>
In-Reply-To: <30269@nixpkgs.nixlore.dev>
References: <30269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30269#issuecomment-335367711
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So if you try setting ```SDKROOT=macosx10.10``` before running that might work. If that works I believe we can wrap it into xcrun.
