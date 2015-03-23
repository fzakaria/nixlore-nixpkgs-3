From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Does the EC2 image builder need to run in a VM?
Date: Mon, 23 Mar 2015 21:46:15 +0000
Message-ID: <6956.c85210718@nixpkgs.nixlore.dev>
In-Reply-To: <6956@nixpkgs.nixlore.dev>
References: <6956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6956#issuecomment-85210718
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh I see, it uses the closure of `config.system.build.toplevel` :frowning: 

Is there no way to get what the closure of a NixOS box would look like without being on it?
