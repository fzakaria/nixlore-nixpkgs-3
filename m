From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitolite: 'dataDir' option
Date: Sat, 01 Nov 2014 23:19:25 +0000
Message-ID: <4773.c61387467@nixpkgs.nixlore.dev>
In-Reply-To: <4773@nixpkgs.nixlore.dev>
References: <4773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4773#issuecomment-61387467
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A little addition -- gitolite home directory is used as a place to store all served git repos, so it's just like data dir for postgres or something like this -- and we typically have options to control those kinds of directories. E.g. I like things like that to be stored in '/srv'.
Upd: well, I have no problem with setting this the other way. Let it be so, then!
