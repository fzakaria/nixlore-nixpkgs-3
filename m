From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add openjdk8
Date: Tue, 20 Jan 2015 00:32:42 +0000
Message-ID: <5833.c70585263@nixpkgs.nixlore.dev>
In-Reply-To: <5833@nixpkgs.nixlore.dev>
References: <5833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5833#issuecomment-70585263
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah never mind misread the above. If at all possible, bootstrapping should be a second step, please try to get jdk8 building first and then we can make it independent of jdk7. If jdk8 requires jdk8 to compile, let me know and I'll see about bootstrapping our way up.
