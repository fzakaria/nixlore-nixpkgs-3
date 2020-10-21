From: "aquarial" <aquarial@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: redshift-plasma-applet appears to add filters to the screen but never remove them
Date: Wed, 21 Oct 2020 18:55:19 +0000
Message-ID: <83250.c713803087@nixpkgs.nixlore.dev>
In-Reply-To: <83250@nixpkgs.nixlore.dev>
References: <83250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83250#issuecomment-713803087
X-GitHub-Login: aquarial
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I closed the PR because there's an upstream fix to the `-P` flag. I'll open another that updates the source, and adds the missing `--replace`
