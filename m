From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chromium plugins are broken
Date: Tue, 10 Jun 2014 20:21:52 +0000
Message-ID: <2799.c45666271@nixpkgs.nixlore.dev>
In-Reply-To: <2799@nixpkgs.nixlore.dev>
References: <2799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2799#issuecomment-45666271
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just dropping by to report that things are working fine with Pepper on dev.
I have this in my .nixpkgs/config.nix :

```
chromium = {
  enablePepperFlash = true;
  enablePepperPDF = true;
};
```

and chromium-dev-with-plugins-36.0.1964.2 works.

On Sun, Jun 8, 2014 at 12:20 PM, Jaka Hudoklin notifications@github.com
wrote:

> Ahh after update, same problem...
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/2799#issuecomment-45433370.
