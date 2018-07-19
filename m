From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgee_0_{6,8}: get rid of legacy libgee
Date: Thu, 19 Jul 2018 19:32:20 +0000
Message-ID: <35910.c406389092@nixpkgs.nixlore.dev>
In-Reply-To: <35910@nixpkgs.nixlore.dev>
References: <35910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35910#issuecomment-406389092
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Most likely it is just a missing `gobjectIntrospection` setup hook. `gee-0.8` is the current version of libgee provided by `gnome3.libgee`.
