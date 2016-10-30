From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tweepy can't be built for python35
Date: Sun, 30 Oct 2016 08:11:37 +0000
Message-ID: <19987.c257137946@nixpkgs.nixlore.dev>
In-Reply-To: <19987@nixpkgs.nixlore.dev>
References: <19987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19987#issuecomment-257137946
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

there are no tests in the archive, so it needs `doCheck = false;`.
