From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "unrar" license is not correct
Date: Sat, 02 Jan 2016 09:47:49 +0000
Message-ID: <12084.c168376413@nixpkgs.nixlore.dev>
In-Reply-To: <12084@nixpkgs.nixlore.dev>
References: <12084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12084#issuecomment-168376413
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, the license was changed by 8fbc082d1, /cc @wkennington. I'm rather certain that [it truly is unfree](https://en.wikipedia.org/wiki/RAR_%28file_format%29). What is worse, I can't see any free alternative except for [what debian packages](https://packages.debian.org/stretch/unrar-free) but that one can't handle newer archive versions. (All other SW I've found is based on the restricted sources of this unrar, including p7zip.)
