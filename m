From: "nckx" <nckx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] popfile: init at 1.1.3
Date: Mon, 18 Jan 2016 00:17:26 +0000
Message-ID: <12436.c172399141@nixpkgs.nixlore.dev>
In-Reply-To: <12436@nixpkgs.nixlore.dev>
References: <12436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12436#issuecomment-172399141
X-GitHub-Login: nckx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @badi: Some important notes: default popfile configuration assumes
> the ability to modify the contents of its installation directory
> it is being run from its installation directory

Yich. `POPFILE_ROOT`, at least, seems to have only one sane place it should ever point to — perhaps we should just go ahead and patch it in?
