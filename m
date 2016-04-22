From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wrapPython: drop python suffixes
Date: Fri, 22 Apr 2016 17:04:35 +0000
Message-ID: <14900.c213514303@nixpkgs.nixlore.dev>
In-Reply-To: <14900@nixpkgs.nixlore.dev>
References: <14900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14900#issuecomment-213514303
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@adnelson We also need to catch cases like `2.7m` I think, although we can probably still limit this regexp more.

Good idea w.r.t. comments -- I'll add them.
