From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swt: 4.5 -> 4.14
Date: Tue, 25 Feb 2020 04:27:02 +0000
Message-ID: <75609.c590677125@nixpkgs.nixlore.dev>
In-Reply-To: <75609@nixpkgs.nixlore.dev>
References: <75609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75609#issuecomment-590677125
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The way it is this breaks some applications. Vuze fails with the following error:

```
(java:5559): Gtk-ERROR **: 05:23:56.219: GTK+ 2.x symbols detected. Using GTK+ 2.x and GTK+ 3 in the same process is not supported
```

I was not able to fix this error, even after removing gtk3 from buildInputs again it still persists.
