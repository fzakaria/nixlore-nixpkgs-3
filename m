From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avidemux: fix build with glibc 2.27
Date: Thu, 12 Apr 2018 15:45:47 +0000
Message-ID: <38815.r111681606@nixpkgs.nixlore.dev>
In-Reply-To: <38815@nixpkgs.nixlore.dev>
References: <38815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38815#pullrequestreview-111681606
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First of all thanks a lot for fixing this, I only have one question: rather than using `substituteInPlace` (which isn't IMO that obvious to reason about changes in the code itself) shouldn't we use the patch from some kind of upstream source (such as using https://github.com/mean00/avidemux2/commit/afdd9c4b876d77a4974d3fa7d9f25caeffbdf13d with `fetchpatch`?)
