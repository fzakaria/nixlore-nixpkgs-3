From: "masipcat" <masipcat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Phosh - Mobile-friendly replacement for the GNOME shell
Date: Sun, 10 May 2020 22:52:24 +0000
Message-ID: <72715.c626402027@nixpkgs.nixlore.dev>
In-Reply-To: <72715@nixpkgs.nixlore.dev>
References: <72715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72715#issuecomment-626402027
X-GitHub-Login: masipcat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Finally I got it working on `gdm`! (still fails on `lightdm`)
![image](https://user-images.githubusercontent.com/775189/81512229-83e6fd00-930e-11ea-80d4-b70cfde750de.png)

@jtojnar btw, if I remove `cmake` building the derivation fails. I'll clean up the current derivations and if you don't mind,I'll open a draft PR to discuss how to fix theses things, it'll be easier than attaching zips...
