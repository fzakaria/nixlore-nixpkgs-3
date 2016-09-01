From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyperterm: init at 0.7.6
Date: Thu, 01 Sep 2016 09:26:00 +0000
Message-ID: <18119.c244025311@nixpkgs.nixlore.dev>
In-Reply-To: <18119@nixpkgs.nixlore.dev>
References: <18119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18119#issuecomment-244025311
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In order for the binary to be available, you need to place it (or a symlink or a wrapper) in $out/bin.
