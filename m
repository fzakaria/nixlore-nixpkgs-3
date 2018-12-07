From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vivaldi: correct hash
Date: Fri, 07 Dec 2018 10:50:33 +0000
Message-ID: <51646.c445195719@nixpkgs.nixlore.dev>
In-Reply-To: <51646@nixpkgs.nixlore.dev>
References: <51646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51646#issuecomment-445195719
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's chromium based so all chromium security issues effect Vivaldi. So backporting is needed.

Yes, but there's no listing of versions released, to see which version adresses a CVE / bumps chromium etc.

> > Do they even consider 1.15.x a "stable branch", that's receiving any updates?

> If you look at the url, on master, we're at the `stable` release.

The 1.15.x version from 18.09 uses the same URL pattern, so there was a major version bump on their stable branch, and we should bump to that version on 18.09 as well.

@worldofpeace Can you prepare a PR for that?
