From: "RoGreat" <RoGreat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Refresh the font cache after a `nixos-rebuild switch`
Date: Mon, 26 Oct 2026 17:31:34 +0000
Message-ID: <57780.c6422937082@nixpkgs.nixlore.dev>
In-Reply-To: <57780@nixpkgs.nixlore.dev>
References: <57780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57780#issuecomment-6422937082
X-GitHub-Login: RoGreat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I know other package managers have something like a "doctor" command ([homebrew](https://docs.brew.sh/Troubleshooting) comes to mind). Perhaps that can clear relevant cache directories that cause issues like this in a home-manager script.

Don't like the thought of running this when there isn't an actual change made.

There's another example for plasma as well. Somewhat posted a similar solution here, could be a helpful model of what to do here: https://github.com/NixOS/nixpkgs/issues/292632#issuecomment-6287527345
