From: "aneeshusa" <aneeshusa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] samba: build with profiling enabled
Date: Sun, 29 Mar 2020 16:12:08 +0000
Message-ID: <82509.r383427757@nixpkgs.nixlore.dev>
In-Reply-To: <82509@nixpkgs.nixlore.dev>
References: <82509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82509#pullrequestreview-383427757
X-GitHub-Login: aneeshusa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Cherry-picked this locally and was able to run my samba server with these changes. Note that profiling is off by default and has to be turned on so I am not too worried about the overhead of compiling this support in - didn't notice much difference locally but also didn't get any hard numbers.

Reviewed-by: aneeshusa <aneeshusa@users.noreply.github.com>
