From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS-16.03 under virtualbox: xorg: no screens found
Date: Mon, 11 Jul 2016 15:58:43 +0000
Message-ID: <16641.c231779242@nixpkgs.nixlore.dev>
In-Reply-To: <16641@nixpkgs.nixlore.dev>
References: <16641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16641#issuecomment-231779242
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@atc- are you able to switch terminals without the video driver crashing? For instance, press "Ctrl-Alt-F1" to switch to tty1 then press "Ctrl-Alt-F7" to switch back to tty7. For every Guest Additions after 5.0.16, this seems to crash the vbox video driver.
