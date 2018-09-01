From: "brainrake" <brainrake@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: Switch to schedutil governor
Date: Sat, 01 Sep 2018 12:15:26 +0000
Message-ID: <42330.c417855747@nixpkgs.nixlore.dev>
In-Reply-To: <42330@nixpkgs.nixlore.dev>
References: <42330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42330#issuecomment-417855747
X-GitHub-Login: brainrake
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can we close this?
- enabling schedutil is solved by e6a37e3
- setting it as the default as it is done in this PR is not effective
- setting it as the default should be a separate PR

Thanks!
