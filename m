From: "dancek" <dancek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] illum: init at 0.4
Date: Sat, 04 Feb 2017 17:26:52 +0000
Message-ID: <22175.c277461078@nixpkgs.nixlore.dev>
In-Reply-To: <22175@nixpkgs.nixlore.dev>
References: <22175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22175#issuecomment-277461078
X-GitHub-Login: dancek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@joachifm thanks for the review. Here's another version with the requested changes implemented.

I assume the Travis CI build will fail again because of `set -o pipefail` now that I removed the explicit `bash` call.
