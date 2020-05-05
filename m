From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sway: gsettings executed from sway/config fails
Date: Tue, 05 May 2020 12:05:52 +0000
Message-ID: <67704.c624015488@nixpkgs.nixlore.dev>
In-Reply-To: <67704@nixpkgs.nixlore.dev>
References: <67704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67704#issuecomment-624015488
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There might be a regression with the GTK wrapper for sway, @primeos what do you think of this ?

EDIT: I'm able to reproduce the issue, I'm currently working on this, I will submit a PR as soon as I figure out what's happening :)
