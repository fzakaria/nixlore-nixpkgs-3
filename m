From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] environment.pathsToLink = [ "/share" ];
Date: Thu, 03 Sep 2015 10:22:45 +0000
Message-ID: <9622.c137402198@nixpkgs.nixlore.dev>
In-Reply-To: <9622@nixpkgs.nixlore.dev>
References: <9622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9622#issuecomment-137402198
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok I can resubmit with `share/{applications,mime, and maybe icons?}`. Not sure if `locale` is useful.

I'm not sure it will make that much of a difference vs including all `/share`.  Here are the directories with > 1Mb of symlinks on my system:

```
12.6 MiB [##########] /man                                                                                                                                                                  
12.6 MiB [######### ] /locale
 3.3 MiB [##        ] /mime
 1.6 MiB [#         ] /icons
```
