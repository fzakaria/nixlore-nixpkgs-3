From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Confusing error during upgrade from 18.09 to 19.09
Date: Fri, 06 Dec 2019 07:46:25 +0000
Message-ID: <73221.c562469399@nixpkgs.nixlore.dev>
In-Reply-To: <73221@nixpkgs.nixlore.dev>
References: <73221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73221#issuecomment-562469399
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should have been fixed since 943508a7fa95ce6aa8f14a9a717881e436b3816e. Can you check if cherry-picking that commit works for you?

We might want to backport that.

cc @fpletz @andir
