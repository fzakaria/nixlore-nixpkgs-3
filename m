From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] viu: 0.1 -> 0.2.1
Date: Fri, 10 May 2019 00:12:48 +0000
Message-ID: <61199.c491110000@nixpkgs.nixlore.dev>
In-Reply-To: <61199@nixpkgs.nixlore.dev>
References: <61199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61199#issuecomment-491110000
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed that gif playback is still unstable: https://github.com/atanunq/viu/issues/12
Otherwise it looks fine, and it doesn't seem like any functionality from 0.1 is impaired.

I'm also wondering what's up with the darwin build. If it's really just a timeout, well, rust builds can not share their dependencies :(
