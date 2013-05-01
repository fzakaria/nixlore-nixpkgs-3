From: "mornfall" <mornfall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Python-gobject update to 3.0.4, for bluez-simple-agent to work
Date: Wed, 01 May 2013 17:01:43 +0000
Message-ID: <486.c17292040@nixpkgs.nixlore.dev>
In-Reply-To: <486@nixpkgs.nixlore.dev>
References: <486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486#issuecomment-17292040
X-GitHub-Login: mornfall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, this breaks pygtk and duplicates pull request #470 (which also has a pygtk fix by including pygobject2 as an extra package)...
