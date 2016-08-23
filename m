From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] idris: fix build not finding dynamic library
Date: Tue, 23 Aug 2016 13:16:34 +0000
Message-ID: <17880.c241726499@nixpkgs.nixlore.dev>
In-Reply-To: <17880@nixpkgs.nixlore.dev>
References: <17880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17880#issuecomment-241726499
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please report the issue upstream. Disabling shared library support is a serious limitation, and IMHO upstream should know about the fact that we have this problem so that they have a chance to investigate what's going on.
