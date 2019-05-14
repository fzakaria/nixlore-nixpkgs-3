From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add support for Epson network scanners
Date: Tue, 14 May 2019 02:43:41 +0000
Message-ID: <60568.c492057452@nixpkgs.nixlore.dev>
In-Reply-To: <60568@nixpkgs.nixlore.dev>
References: <60568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60568#issuecomment-492057452
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@risicle these build tools are amazing! I've just built a VM with my configuration and this branch (that is based on master) and validated that `scanimage -L` shows the remote scanner and that `scanimage > file` generates an image.
