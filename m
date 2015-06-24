From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The setup-hook of Qt5 add unwanted dependencies to packages.
Date: Wed, 24 Jun 2015 12:44:56 +0000
Message-ID: <8483.c114855184@nixpkgs.nixlore.dev>
In-Reply-To: <8483@nixpkgs.nixlore.dev>
References: <8483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8483#issuecomment-114855184
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What we're talking about is depending on `qtwebkit` indirectly, through a transitive dependency. The setup-hook isn't creating new dependencies.
