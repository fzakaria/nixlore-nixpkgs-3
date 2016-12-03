From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PATH in /var/lib/cups/cupsd.conf can become outdated
Date: Sat, 03 Dec 2016 16:48:27 +0000
Message-ID: <20806.c264650506@nixpkgs.nixlore.dev>
In-Reply-To: <20806@nixpkgs.nixlore.dev>
References: <20806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20806#issuecomment-264650506
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> cupsd.conf is some kind of ad-hoc mix between XML and custom plain format

Its man page says:

```
CONFORMING TO
       The cupsd.conf file format is based on the Apache HTTP Server configuration file format.
```

... but a bit of googling didn't turn up any pre-existing programs designed to read / write that format.  (Maybe there is something buried in apache `httpd`, who knows?)
