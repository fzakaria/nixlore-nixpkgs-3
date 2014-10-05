From: "khumba" <khumba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] New packages: claws-mail-3.10.1, libetpan-1.5.
Date: Sun, 05 Oct 2014 16:38:37 +0000
Message-ID: <4381.c57943420@nixpkgs.nixlore.dev>
In-Reply-To: <4381@nixpkgs.nixlore.dev>
References: <4381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4381#issuecomment-57943420
X-GitHub-Login: khumba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One fun note is that paths to plugins are stored absolutely in
clawsrc, so if you switch Claws versions then you should unload and
reload all of your plugins.
