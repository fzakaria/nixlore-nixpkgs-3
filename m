From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rename `inotifyTools` to `inotify-tools`
Date: Wed, 26 Aug 2015 17:21:32 +0000
Message-ID: <9456.c135113518@nixpkgs.nixlore.dev>
In-Reply-To: <9456@nixpkgs.nixlore.dev>
References: <9456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9456#issuecomment-135113518
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At the bottom of `all-packages.nix` there is a section for aliases:

```
  # Attributes for backward compatibility.
  adobeReader = adobe-reader;
  ...
```
