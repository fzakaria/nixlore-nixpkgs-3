From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bundler installs gems using the wrong ruby
Date: Fri, 27 Jan 2017 11:41:28 +0000
Message-ID: <22127.c275647528@nixpkgs.nixlore.dev>
In-Reply-To: <22127@nixpkgs.nixlore.dev>
References: <22127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22127#issuecomment-275647528
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is also the ruby `dev` passthru who contains both bundix and bundler for the selected ruby version. I'm not sure if I want to keep that in the future though as the whole development story is not streamlined yet.
