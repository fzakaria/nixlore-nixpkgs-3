From: "christopher-l" <christopher-l@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spotify: fix icons
Date: Mon, 01 Feb 2016 13:40:53 +0000
Message-ID: <12745.c177976003@nixpkgs.nixlore.dev>
In-Reply-To: <12745@nixpkgs.nixlore.dev>
References: <12745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12745#issuecomment-177976003
X-GitHub-Login: christopher-l
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there any reason not to use symbolic links here? (I realize the icons are small.)

Not that I am aware of. The previous package copied the `spotify.desktop` file, so I also started copying things. As I see it, the icons could even be moved. Is there some kind of best practice for this?
