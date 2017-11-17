From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `dropbox-cli` may need to be renamed
Date: Fri, 17 Nov 2017 15:35:34 +0000
Message-ID: <29504.c345276693@nixpkgs.nixlore.dev>
In-Reply-To: <29504@nixpkgs.nixlore.dev>
References: <29504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29504#issuecomment-345276693
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nautilus-dropbox provides two components: a Nautilus plugin and a command-line interface to the Dropbox server. Our package strips out the plugin and installs the CLI.
