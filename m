From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plasma 5.11.1 shows black screen after login through sddm
Date: Wed, 25 Oct 2017 12:37:09 +0000
Message-ID: <30789.c339315736@nixpkgs.nixlore.dev>
In-Reply-To: <30789@nixpkgs.nixlore.dev>
References: <30789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30789#issuecomment-339315736
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the exact same issue after upgrading on unstable channel. I tried with both sddm and lightdm. Deleting the home directory didn't help but with a new user plasma works. So it seems that there is some user specific cache/configuration outside the home directory. @peterhoeg if you create a new user, does it work then?
