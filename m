From: "Baughn" <Baughn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd 238 breaks my mouse
Date: Mon, 26 Mar 2018 12:02:57 +0000
Message-ID: <37744.c376142275@nixpkgs.nixlore.dev>
In-Reply-To: <37744@nixpkgs.nixlore.dev>
References: <37744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37744#issuecomment-376142275
X-GitHub-Login: Baughn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat I can confirm both that the patch restores basic mouse function, and that it makes some of my buttons stop working. Ref. https://github.com/systemd/systemd/issues/8579

This bug would only affect users with 17 (16?) or more buttons, but it's a complete show-stopper for those who have one. With the patch... well, not as much of a show-stopper, but then it risks users deciding their mouse is broken.
