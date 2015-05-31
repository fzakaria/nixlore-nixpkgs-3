From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox doesn't have a .desktop file
Date: Sun, 31 May 2015 12:06:07 +0000
Message-ID: <4069.c107162592@nixpkgs.nixlore.dev>
In-Reply-To: <4069@nixpkgs.nixlore.dev>
References: <4069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4069#issuecomment-107162592
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use `firefoxWrapper` package instead of just `firefox`. This is a naming problem -- you shouldn't use just `firefox` as a user. Maybe we need this rename...
