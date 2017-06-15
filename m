From: "gabesoft" <gabesoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fixed meteor Future is not defined error
Date: Thu, 15 Jun 2017 15:36:42 +0000
Message-ID: <26127.c308775779@nixpkgs.nixlore.dev>
In-Reply-To: <26127@nixpkgs.nixlore.dev>
References: <26127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26127#issuecomment-308775779
X-GitHub-Login: gabesoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think something changed upstream so that `Future` is not global any more. But, we have to make this change here since meteor needs to get patched during the install. @cstrahan could shed some more light on this.
