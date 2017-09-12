From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] kubernetes: 1.5.6 -> 1.7.1
Date: Tue, 12 Sep 2017 21:01:14 +0000
Message-ID: <25426.c328983190@nixpkgs.nixlore.dev>
In-Reply-To: <25426@nixpkgs.nixlore.dev>
References: <25426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25426#issuecomment-328983190
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So while these tests are not perfect and are a bit complex, well at least now we have them. Thanks!

 So i was just wondering what's the smallest possible single node setup without all cert generation thingy, well that's something what most of nixos users will have, and we want to keep it simple. Will you do this @matejc?

After that is done, I'm all for LGTM, as we spent a lot of time on this, it's battle tested in production and except for e2e tests, it's close to perfect.
