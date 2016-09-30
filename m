From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lightdm: Fix regression from 29caa185a7e4aaa0d621a4f117f3e8f653261fda
Date: Fri, 30 Sep 2016 11:39:27 +0000
Message-ID: <19054.c250723754@nixpkgs.nixlore.dev>
In-Reply-To: <19054@nixpkgs.nixlore.dev>
References: <19054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19054#issuecomment-250723754
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@obadz I would rather keep the commit and add fixes for all the WMs, but it is many WMs and more than I can realistically test changes to before 16.09 is released. I'm going to revert the change now, and I think if we can come up with a fix which doesn't impact existing workflows we'll backport.
