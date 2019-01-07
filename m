From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request `zulip` (server, not `zulip-desktop`)
Date: Mon, 07 Jan 2019 22:55:22 +0000
Message-ID: <50209.c452111709@nixpkgs.nixlore.dev>
In-Reply-To: <50209@nixpkgs.nixlore.dev>
References: <50209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50209#issuecomment-452111709
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rht first of all, do you intend to continue working on this? I'm not sure if I want to spend time one this (yet), but if so it would be better if we join forces, it would be a shame if we have two different PRs in the end as packaging this is rather complex.

As I know some people who were also interested in having this packaged, I also had a look at this. First of all I guess I'm against using their installer. I don't understand it entirely yet, but patching this accordingly to get it working on NixOS would be far too much effort. I'd propose an approach similar to the one taken for GitLab where we created our own module with all functionality implemented here rather than patching one of upstream's installation approaches.
