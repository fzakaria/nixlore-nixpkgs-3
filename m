From: "phunehehe" <phunehehe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jam: add yacc as build input (release-15.09)
Date: Wed, 03 Feb 2016 13:49:54 +0000
Message-ID: <12589.c179244122@nixpkgs.nixlore.dev>
In-Reply-To: <12589@nixpkgs.nixlore.dev>
References: <12589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12589#issuecomment-179244122
X-GitHub-Login: phunehehe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

looks like a safe thing to retry?

```
fetching path ‘/nix/store/kzpif8pj8hqim2gkq8z5xba4hjsbgan1-giflib-5.0.6’...
*** Downloading ‘http://cache.nixos.org/nar/0y0lj8yzxsj8qi2nr4qba1b455b5sx6lv4g8pvjy5n7g6shvr39w.nar.xz’ to ‘/nix/store/kzpif8pj8hqim2gkq8z5xba4hjsbgan1-giflib-5.0.6’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 69140  100 69140    0     0   568k      0 --:--:-- --:--:-- --:--:--  577k
fetching path ‘/nix/store/581skdd04a8dwj5avs5fvhly9lziyg6q-giflib-5.1.0’...
curl: (22) The requested URL returned error: 404 Not Found
bzip2: Compressed file ends unexpectedly;
    perhaps it is corrupted?  *Possible* reason follows.
bzip2: Inappropriate ioctl for device
    Input file = (stdin), output file = (stdout)
It is possible that the compressed file(s) have become corrupted.
You can use the -tvv option to test integrity of such files.
You can use the `bzip2recover' program to attempt to recover
data from undamaged sections of corrupted files.
error: unexpected end-of-file
download of ‘http://hydra.nixos.org/nar/va6iqyzmg4w7g3g2gg4wfavhvnnlb2s1-gdm-3.14.2.tar.xz’ failed: No such file or directory
could not download ‘/nix/store/va6iqyzmg4w7g3g2gg4wfavhvnnlb2s1-gdm-3.14.2.tar.xz’ from any binary cache
```
