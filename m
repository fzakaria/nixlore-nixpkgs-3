From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python: docker: build failure on Darwin
Date: Tue, 10 Dec 2019 01:44:11 +0000
Message-ID: <75355.c563550086@nixpkgs.nixlore.dev>
In-Reply-To: <75355@nixpkgs.nixlore.dev>
References: <75355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75355#issuecomment-563550086
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

unfortunately the sandbox environment does create really long paths, too long for darwin to handle by default, I'll disable the affected tests
