From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Various evil-related packages broken since the last ELPA bump
Date: Sat, 11 Jan 2020 19:01:41 +0000
Message-ID: <77455.c573344850@nixpkgs.nixlore.dev>
In-Reply-To: <77455@nixpkgs.nixlore.dev>
References: <77455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77455#issuecomment-573344850
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverting `undo-tree` from 0.7.0 to 0.6.5 seems to be enough to make most of the evil packages build again.
