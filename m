From: "bennofs" <bennofs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to set GTKLookAndFeel in Java (Swing) applications
Date: Sat, 18 Jun 2016 22:52:42 +0000
Message-ID: <12472.c226969396@nixpkgs.nixlore.dev>
In-Reply-To: <12472@nixpkgs.nixlore.dev>
References: <12472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12472#issuecomment-226969396
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Profpatsch Java already does depend on GTK+ anyway

```
~ (master=) nix-store -qR software/jdk8/ | grep gtk+
/nix/store/h6mmww01qv06azwh98sq5jg36p1j2s9r-gtk+-2.24.30
```
