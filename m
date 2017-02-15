From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/78] Adding setcap-wrapper functionality to Nix
Date: Wed, 15 Feb 2017 07:42:36 +0000
Message-ID: <16654.c279939077@nixpkgs.nixlore.dev>
In-Reply-To: <16654@nixpkgs.nixlore.dev>
References: <16654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16654#issuecomment-279939077
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why did ping change permissions?

New:
```
-r-x--x--x 1 root root       17680 Feb 15 08:36 ping
```

vs old (on release-16.09):

```
-r-s--x--x 1 root root       12856 Feb 15 08:36 ping
```

I guess this reflects a change in the defaults of the wrappers?
