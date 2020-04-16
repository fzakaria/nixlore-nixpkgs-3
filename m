From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] systemd: 243.7 -> 245
Date: Thu, 16 Apr 2020 15:38:43 +0000
Message-ID: <85334.c614729738@nixpkgs.nixlore.dev>
In-Reply-To: <85334@nixpkgs.nixlore.dev>
References: <85334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85334#issuecomment-614729738
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@andir 

 - I assume this should have been a "does support" - I wouldn't want to start using `networkctl reconfigure` just now, but leave that to a future PR
 - good point, we might want to disable homed in meson until someone checked if it works and wrote a VM test for it, to ensure it keeps working

@Mic92 fair enough. Take care, and thanks for your work so far :-)
