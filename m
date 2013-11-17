From: "viric" <viric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Awesome: fix issue with awesome-client, add expression for 3.5
Date: Sun, 17 Nov 2013 10:39:14 +0000
Message-ID: <1212.c28646183@nixpkgs.nixlore.dev>
In-Reply-To: <1212@nixpkgs.nixlore.dev>
References: <1212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1212#issuecomment-28646183
X-GitHub-Login: viric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Sun, Nov 17, 2013 at 02:25:00AM -0800, lovek323 wrote:

> @viric: The configuration syntax with 3.5 is not compatible with 3.4. I opted to add a new expression instead of updating the existing one because it is a breaking change.

Maybe the best is to make the 3.5 default, and allow to set 3.4 apart? Otherwise
new people may now start using the 3.4.
