From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add uWSGI application server
Date: Sat, 03 Jan 2015 17:10:50 +0000
Message-ID: <5277.c68601839@nixpkgs.nixlore.dev>
In-Reply-To: <5277@nixpkgs.nixlore.dev>
References: <5277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5277#issuecomment-68601839
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've thought about this -- emperor mode and multiple systemd services implement the same thing, if one would describe everything in his configuration. If not, emperor mode can be more flexible, as we can state a directory and add or remove services from it. If emperor mode would be enough for everyone, we can leave this as a single systemd service -- are there any usecases where multiple services would be better?
