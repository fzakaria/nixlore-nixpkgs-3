From: "andrewchambers" <andrewchambers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Google cloud image for 18.03 is not public.
Date: Fri, 20 Apr 2018 09:21:28 +0000
Message-ID: <38623.c383038740@nixpkgs.nixlore.dev>
In-Reply-To: <38623@nixpkgs.nixlore.dev>
References: <38623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38623#issuecomment-383038740
X-GitHub-Login: andrewchambers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This page https://nixos.wiki/wiki/Install_NixOS_on_GCE
```
$ gsutil ls -l gs://nixos-images
 256556736  2014-12-17T10:51:00Z  gs://nixos-images/nixos-14.10pre-git-x86_64-linux.raw.tar.gz
 291081495  2015-01-16T16:36:46Z  gs://nixos-images/nixos-14.12.323.91643074-x86_64-linux.raw.tar.gz
 290985235  2014-12-19T12:45:58Z  gs://nixos-images/nixos-14.12.542.4c9ef9f7-x86_64-linux.raw.tar.gz
 262259697  2018-04-06T08:25:44Z  gs://nixos-images/nixos-image-18.03.131802.4b4bbce199d-x86_64-linux.raw.tar.gz
```

There is definitely a new image someone added too.

The bucket url you listed is not public either. To be honest, I didn't trust those images and built my own. I made this issue to benefit other people.
