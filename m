From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Move from GitHub long-term
Date: Fri, 08 Jun 2018 19:40:48 +0000
Message-ID: <41448.c395867880@nixpkgs.nixlore.dev>
In-Reply-To: <41448@nixpkgs.nixlore.dev>
References: <41448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41448#issuecomment-395867880
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am not sure why GitLab is pushed so much, since there is also https://www.atlassian.com/software/views/open-source-license-request.

Because GitLab has a libre version that we could self-host, and even EE version has all source code available (with JS under a free license), while Atlassian is just as bad as GitHub is in this regard.

For example, if you look at software that comes on NixOS install DVD, overwhelming majority of developers of that software will use GitLab, cgit, Pagure, gitweb, gitolite, etc. I would argue there is a reason for why that is the case, and I think by using GitHub we ironically are somewhat alienated from upstream, the larger Linux community and some of the users.

This is about [setting policy](https://github.com/NixOS/nixpkgs/pull/36881#issuecomment-372695698).

There are of course other options: Gitea is fully community-driven, @thoughtpolice [makes a case for Phabricator](https://discourse.nixos.org/t/github-was-purchased-by-microsoft/313/22). This issue is about moving from GitHub in general, not to GitLab specifically.

See https://github.com/NixOS/nixpkgs/issues/41448#issuecomment-394401494, https://github.com/NixOS/nixpkgs/issues/41448#issuecomment-394427607.
