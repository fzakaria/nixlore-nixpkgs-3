From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: USB redirect broken in virt-viewer
Date: Fri, 09 Mar 2018 14:04:12 +0000
Message-ID: <36533.c371820646@nixpkgs.nixlore.dev>
In-Reply-To: <36533@nixpkgs.nixlore.dev>
References: <36533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36533#issuecomment-371820646
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Anyway, this should fail with an appropriate message if the setuid wrapper doesn't exist. 
@Mic92 has also suggested putting this into a nixos module.
