From: "chexxor" <chexxor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add ZNC module
Date: Fri, 23 May 2014 23:29:03 +0000
Message-ID: <2582.c44070128@nixpkgs.nixlore.dev>
In-Reply-To: <2582@nixpkgs.nixlore.dev>
References: <2582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2582#issuecomment-44070128
X-GitHub-Login: chexxor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure, I'll put the ids in that file.

I was also thinking about that, specifying a config, but the ZNC docs say it's not a good idea to do that:

```
"To generate a basic configuration file, run znc --makeconf after
installation. It is NOT a good idea to create a new config file manually,
please use znc --makeconf!" - http://wiki.znc.in/Configuration
```

If you have an idea to add a config file, I'll let you add a patch after this is merged.

Why am I so slow with these fixes? Work, firstly. Then, I'm out of disk space, and I want to make a VM to test out new options for this module. I've figured out how to use a flash drive for hosting a VM box, so I can work on this a bit more now.
