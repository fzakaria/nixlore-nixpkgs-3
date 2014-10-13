From: "ellis" <ellis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] New package: lxqt 0.7
Date: Mon, 13 Oct 2014 18:54:02 +0000
Message-ID: <4347.c58937674@nixpkgs.nixlore.dev>
In-Reply-To: <4347@nixpkgs.nixlore.dev>
References: <4347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4347#issuecomment-58937674
X-GitHub-Login: ellis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bjornfor: Yes, it's a general patch -- currently, any Qt application that uses QSettings won't find the global settings files, and this patch fixes that (even better would be to fix QSettings).  Ok, I'll submit a patch for the qt package in the next few days.
