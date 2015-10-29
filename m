From: "aflatter" <aflatter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Heroku toolbelt core plugins don't work
Date: Thu, 29 Oct 2015 09:52:27 +0000
Message-ID: <10298.c152131346@nixpkgs.nixlore.dev>
In-Reply-To: <10298@nixpkgs.nixlore.dev>
References: <10298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10298#issuecomment-152131346
X-GitHub-Login: aflatter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rehno-lindeque As a work-around, it should be possible to grab the node tarball and compile it yourself within `~/.heroku/node-v4.2.1-darwin-x64`. Didn't try it myself yet.
