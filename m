From: "memberbetty" <memberbetty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: google-chrome-stable segfaults on image upload
Date: Thu, 14 Feb 2019 18:34:53 +0000
Message-ID: <51870.c463739861@nixpkgs.nixlore.dev>
In-Reply-To: <51870@nixpkgs.nixlore.dev>
References: <51870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51870#issuecomment-463739861
X-GitHub-Login: memberbetty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@flokli The most likely underlying bug is this one: https://gitlab.gnome.org/GNOME/glib/issues/1645. 

Do you know whether that is already fixed in any version of NixOS and whether Chrome dynamically links to that one?
