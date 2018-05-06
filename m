From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lib/types: Fix coercedTo check
Date: Sun, 06 May 2018 13:50:18 +0000
Message-ID: <36638.r117844034@nixpkgs.nixlore.dev>
In-Reply-To: <36638@nixpkgs.nixlore.dev>
References: <36638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36638#pullrequestreview-117844034
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Sorry for the delay.

* I prefer the new wording as it explicit the manipulated type. (maybe preferred?)
* Thanks for adding tests
* I do not think the overhead would be a big deal at the moment, and if it is, then this can probably be separated in multiple options.

[![blind-review](https://github.com/blindreviews3.png)](https://github.com/zombie/blind-reviews "Review performed in blind mode")

Reviewed-by: nbp <nbp@users.noreply.github.com>
