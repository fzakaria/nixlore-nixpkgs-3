From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Improve memory consumption of overriding functions
Date: Thu, 27 Oct 2016 06:17:00 +0000
Message-ID: <19815.c256555929@nixpkgs.nixlore.dev>
In-Reply-To: <19815@nixpkgs.nixlore.dev>
References: <19815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19815#issuecomment-256555929
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One thing that is highly desirable, IMO, is for overrides to "stack" (or be "composable"), so if we make any changes, I'd strongly suggest making sure we don't lose that feature.
