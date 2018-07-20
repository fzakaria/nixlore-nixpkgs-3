From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openvpn: document how to import an external config
Date: Fri, 20 Jul 2018 08:33:14 +0000
Message-ID: <43676.c406529111@nixpkgs.nixlore.dev>
In-Reply-To: <43676@nixpkgs.nixlore.dev>
References: <43676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43676#issuecomment-406529111
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, Sarah, your points make absolute sense!
I created this PR after porting some some old custom vpn code and was so mentally fixated on my own implementation that I didn't notice (1).

I've created a commit that documents the use of `config ...`. If it looks good to you, I'll squash the old obsolete commits.
