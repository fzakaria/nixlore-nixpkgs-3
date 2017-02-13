From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can we undeprecate/unlock the wiki?
Date: Mon, 13 Feb 2017 20:51:16 +0000
Message-ID: <22599.c279518128@nixpkgs.nixlore.dev>
In-Reply-To: <22599@nixpkgs.nixlore.dev>
References: <22599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22599#issuecomment-279518128
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Indexing the wiki would be useful IMHO, but shadowing the manuals on topics present in both is bad. (I suppose one can't specify the priority somehow.)

What if we were to auto-publish locked wiki pages which literally contain each section of the manual? The wiki would immediately contain a lot of high-quality documentation!

New official manual sections could even begin life as wiki pages, and when they reach a certain point of polish they could become part of the official manual in git and would be auto-published from then on.  The "Talk" pages associated with each of the auto-published pages could be left editable for extra discussion or commentary.

Or we could try to automate adding links to the top of wiki pages matching manual sections over to the official docs.  Or just strongly encourage wiki editors to link to official docs wherever possible.
