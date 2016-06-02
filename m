From: "dvc94ch" <dvc94ch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Laptop overheating caused by gnome tracker
Date: Thu, 02 Jun 2016 13:32:24 +0000
Message-ID: <15921.c223292225@nixpkgs.nixlore.dev>
In-Reply-To: <15921@nixpkgs.nixlore.dev>
References: <15921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15921#issuecomment-223292225
X-GitHub-Login: dvc94ch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So tracker-control doesn't exist anymore:
https://git.gnome.org/browse/tracker/commit/?id=25bb56cf04491573dc2320a959054ac4e374eeb7

I tried setting the gsettings and then `tracker reset -r`, but it doesn't prevent my cpu from revving.
