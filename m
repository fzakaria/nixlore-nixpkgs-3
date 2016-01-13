From: "christopher-l" <christopher-l@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] update spotify to 1.0.19.106
Date: Wed, 13 Jan 2016 17:26:48 +0000
Message-ID: <12191.c171371658@nixpkgs.nixlore.dev>
In-Reply-To: <12191@nixpkgs.nixlore.dev>
References: <12191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12191#issuecomment-171371658
X-GitHub-Login: christopher-l
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Didn't think to test this. Thanks for pointing it out.

It seems that gnome.zenity needs to be installed in order to add local sources. Should this dependency be modeled here?

update:
`propagatedUserEnvPkgs = [ gnome.zenity ];` seems to work. Is this how this should be done?
