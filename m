From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ruby-modules gem-config: add rainbow
Date: Fri, 12 May 2017 15:32:04 +0000
Message-ID: <25739.r37871633@nixpkgs.nixlore.dev>
In-Reply-To: <25739@nixpkgs.nixlore.dev>
References: <25739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25739#pullrequestreview-37871633
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I'd recommend moving the rainbow_make attr out and into the let binding above (where v8 is defined), and also undo the `rec` bit. Other than that, looks fine to me.
