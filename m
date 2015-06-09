From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] An importable modulesPath, once again
Date: Tue, 09 Jun 2015 13:18:56 +0000
Message-ID: <8204.c110354288@nixpkgs.nixlore.dev>
In-Reply-To: <8204@nixpkgs.nixlore.dev>
References: <8204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8204#issuecomment-110354288
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nbp anyway, can we split the discussion into two parts?
1. whether this is a "good" (or simple, at least) way to get `modulesPath` back
2. whether people should want `modulesPath` going forward

Both @shlevy and @edolstra seem to be okay with 1. I still have some work to do to convince Eelco at least of 2, but that can happen later (or I can be convinced that it isn't useful), but I'd rather not hold up 1 for that. Do you have a view on that?
