From: "MP2E" <MP2E@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] androidEnv.platformTools: add /bin
Date: Sun, 26 Apr 2015 07:38:12 +0000
Message-ID: <7515.c96338089@nixpkgs.nixlore.dev>
In-Reply-To: <7515@nixpkgs.nixlore.dev>
References: <7515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7515#issuecomment-96338089
X-GitHub-Login: MP2E
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems this causes a collision for users with the Android SDK already installed

00:33 < ewemoa> it's not obvious to me that having to deal with collisions by default is better than some folks not having to do overriding... :)

It does seem to me that this PR is merely trading one inconvenience for another. Is there a better way?
