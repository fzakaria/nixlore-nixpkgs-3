From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gtk3 has a runtime dependency on glib.dev
Date: Fri, 09 Dec 2016 16:16:06 +0000
Message-ID: <21022.c266053568@nixpkgs.nixlore.dev>
In-Reply-To: <21022@nixpkgs.nixlore.dev>
References: <21022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21022#issuecomment-266053568
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just found in the changelog
```
commit 2819dd60b7b2feaa0609c1017e20105852ca92e4
Author: Benjamin Otte <otte@redhat.com>
Date:   Fri Jul 23 10:49:26 2010 +0200

    notify: Readd g_object_notify_queue_from_object()

    gobjectnotifyqueue.c is a public header, so we cannot remove
    files from
    it. (Yes you read that right, this .c file is a public header. See
    your
    installation directory.)
```
