From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jellyfin: update to 10.4.1, port test to python
Date: Fri, 08 Nov 2019 20:56:27 +0000
Message-ID: <73064.r314455104@nixpkgs.nixlore.dev>
In-Reply-To: <73064@nixpkgs.nixlore.dev>
References: <73064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73064#pullrequestreview-314455104
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The test looks good, though the issues with base url look pretty difficult.
Every person on unstable and 20.03 in the future would have to do the steps outlined in the Release Note?
I'm not sure how we could handle this migration in nixos. Ideally the module will perform this when jellyfin matches the version constraint it which it needs to be performed.
