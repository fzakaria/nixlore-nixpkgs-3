From: "mehlon" <mehlon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] github: add title 'Package request' to issue template
Date: Sat, 25 Apr 2020 15:31:07 +0000
Message-ID: <85887.c619396678@nixpkgs.nixlore.dev>
In-Reply-To: <85887@nixpkgs.nixlore.dev>
References: <85887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85887#issuecomment-619396678
X-GitHub-Login: mehlon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Of course this is not strictly necessary. But it makes the "issues" tab more visually consistent: if it starts with "Package request", it's a package request, and vice versa. Sure, there's already a label, but the label is the same blue as "bug", and is shown to the right of the issue title. Since one would read the issue title from left to right, you'd have to first read the title and then look at the label before figuring out what kind of issue it is.
Also, most people already tend to add "Package request" to their issue title anyway, so adding this would save a bit of time for them.
