From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rustc: 1.21.0 -> 1.22.1
Date: Fri, 24 Nov 2017 14:28:15 +0000
Message-ID: <31982.c346840181@nixpkgs.nixlore.dev>
In-Reply-To: <31982@nixpkgs.nixlore.dev>
References: <31982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31982#issuecomment-346840181
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@orivej for bokeh, I am getting the following error at the check phase:
```
  File "bokeh/models/annotations.py", line 15, in <module>
    from ..core.property_mixins import FillProps, LineProps, TextProps
ImportError: cannot import name FillProps
```
