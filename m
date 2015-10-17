From: "khumba" <khumba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: plugin "fancy" in Claws Mail is not working
Date: Sat, 17 Oct 2015 21:34:36 +0000
Message-ID: <10421.c148953639@nixpkgs.nixlore.dev>
In-Reply-To: <10421@nixpkgs.nixlore.dev>
References: <10421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10421#issuecomment-148953639
X-GitHub-Login: khumba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Very sorry about this, this is fixed in master but is not on the release-15.09 branch.  `shared_mime_info` needs to be a dependency of Claws.  @vcunat, @lethalman, would it be possible to cherry-pick 268b4d5 onto release-15.09 to fix this issue, and also c39a557 and 4eb5068  to fix subsequent file conflicts with `hicolor_icon_theme` and `shared_mime_info`, please?
