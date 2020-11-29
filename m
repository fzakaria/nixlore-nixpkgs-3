From: "leo60228" <leo60228@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] vvvvvv: init at 2.3-git-2020-11-22
Date: Sun, 29 Nov 2020 16:29:19 +0000
Message-ID: <79068.c735420111@nixpkgs.nixlore.dev>
In-Reply-To: <79068@nixpkgs.nixlore.dev>
References: <79068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79068#issuecomment-735420111
X-GitHub-Login: leo60228
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm pretty sure that due to the `requireFile` and `fetchurl` having the same hash the `requireFile` will just get the data.zip from the binary cache without prompting the user.
