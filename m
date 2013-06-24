From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VirtualBox Extension Pack do not use requireFile (to prevent PUEL violations) anymore
Date: Mon, 24 Jun 2013 14:02:20 +0000
Message-ID: <672.c19908486@nixpkgs.nixlore.dev>
In-Reply-To: <672@nixpkgs.nixlore.dev>
References: <672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/672#issuecomment-19908486
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM :+1:

**edit:** However I'd word it like this:

```
      In order to use the extension pack, you need to comply with the VirtualBox
      Personal Use and Evaluation License (PUEL).

      Please be sure to head over to:

      http://www.virtualbox.org/wiki/VirtualBox_PUEL 

      Once you've read and understand the terms and conditions, you can proceed
      by invoking the following command:

      nix-prefetch-url "${url}"
```

(I'm not a native speaker either, but it probably isn't as terse as your version)
