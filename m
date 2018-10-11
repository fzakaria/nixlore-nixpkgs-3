From: "brendan-hall" <brendan-hall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] now-cli: init at 11.4.6
Date: Thu, 11 Oct 2018 02:01:14 +0000
Message-ID: <48193.c428792148@nixpkgs.nixlore.dev>
In-Reply-To: <48193@nixpkgs.nixlore.dev>
References: <48193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48193#issuecomment-428792148
X-GitHub-Login: brendan-hall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was quite surprised to find that genericBuild can't handle plain .gz files.
Have I written the unpack correctly? I couldn't find anything stating how to leave the downloaded files or the newly unpacked.
