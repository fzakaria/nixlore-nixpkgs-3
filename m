From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nautilus use incorrect file associations
Date: Sun, 28 Jan 2018 15:08:31 +0000
Message-ID: <34349.c361069769@nixpkgs.nixlore.dev>
In-Reply-To: <34349@nixpkgs.nixlore.dev>
References: <34349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34349#issuecomment-361069769
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

arf nautilus sees "Type text/plain" for an image os that's why it opens it
with sublime. I'll try to ask on #nautilus what's hte detection mechanism.

2018-01-29 0:01 GMT+09:00 Jan Tojnar <notifications@github.com>:

> gio is just part of glib.dev and it should not be needed (I think it
> should internally use the same glib functions as Nautilus). What type do
> you see in the properties of the file in Nautilus?
>
> Also maybe #nautilus can be more helpful.
>
> —
> You are receiving this because you authored the thread.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/34349#issuecomment-361069288>,
> or mute the thread
> <https://github.com/notifications/unsubscribe-auth/AA2FOvXN9jdwjyOb7d3T9K6zzMuk7sqIks5tPIu6gaJpZM4Rvniv>
> .
>
