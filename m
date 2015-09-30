From: "khumba" <khumba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: claws-mail: installing collides with shared_mime_info
Date: Wed, 30 Sep 2015 16:46:19 +0000
Message-ID: <10156.c144472458@nixpkgs.nixlore.dev>
In-Reply-To: <10156@nixpkgs.nixlore.dev>
References: <10156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10156#issuecomment-144472458
X-GitHub-Login: khumba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep, it's a known bug.  I haven't tried the attached patch to add
proper XDG support.

http://www.thewildbeast.co.uk/claws-mail/bugzilla/show_bug.cgi?id=2850

Could set the priority.  For a "proper" fix I'd prefer to patch the
path in if that's alright since priority is somewhat magic and since
it's a link we're explicitly creating that's causing problems.
Thoughts?
