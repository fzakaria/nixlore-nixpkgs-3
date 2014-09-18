From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Added termite package and updated vte to be compatible.
Date: Thu, 18 Sep 2014 21:15:32 +0000
Message-ID: <4154.c56104386@nixpkgs.nixlore.dev>
In-Reply-To: <4154@nixpkgs.nixlore.dev>
References: <4154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4154#issuecomment-56104386
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wouldn't bump vte in gnome 3.10. Also consider gnome 3.10 will be dropped. I suggest you to force vte to be the one of gnome 3.12 for your derivation.
