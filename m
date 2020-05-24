From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchgitlab: escape rev to support "+" in it
Date: Sun, 24 May 2020 20:16:30 +0000
Message-ID: <88810.c633291563@nixpkgs.nixlore.dev>
In-Reply-To: <88810@nixpkgs.nixlore.dev>
References: <88810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88810#issuecomment-633291563
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it supports tags and the issue here is just escaping of special characters (`+` is encoding of  ` `). After all, we use tags with `fetchFromGitLab` all the time.
