From: "the-kenny" <the-kenny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rawtherapee: 5.0-r1 -> 5.0-r1 with gtk3 support
Date: Thu, 23 Feb 2017 21:25:11 +0000
Message-ID: <22911.c282125981@nixpkgs.nixlore.dev>
In-Reply-To: <22911@nixpkgs.nixlore.dev>
References: <22911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22911#issuecomment-282125981
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@2chilled Any thoughts on my comment earlier? I'm not sure if there's a point in adding this suffix at all - to me it seems like it doesn't provide any benefit (as it doesn't really matter in nixpkgs if a package depends on `gtk2` or `gtk3` - dependencies are handled transparently)
