From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking of projects that are migrating from GitHub (to GitLab, etc.)
Date: Wed, 06 Jun 2018 15:19:48 +0000
Message-ID: <41477.c395107584@nixpkgs.nixlore.dev>
In-Reply-To: <41477@nixpkgs.nixlore.dev>
References: <41477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41477#issuecomment-395107584
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think crawling the web for information about packages is hard. It seems like every package does things slightly differently. 

nixpkgs-update uses Repology to get information about the URLs for sources and it can even change the URL for a `fetchurl` src derivation. It should be possible to detect the switch from GitHub to GitLab and change the fetcher. If someone knows an example of a project that has made the move, I'd like to hear about it so I can try testing switcher code on it.
