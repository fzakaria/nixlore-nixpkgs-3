From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Support sensible NixOS-on-EC2 startup from userdata
Date: Wed, 25 Mar 2015 00:38:35 +0000
Message-ID: <6662.c85760900@nixpkgs.nixlore.dev>
In-Reply-To: <6662@nixpkgs.nixlore.dev>
References: <6662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6662#issuecomment-85760900
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, NixOps currently assumes it can just dump a public/private (temporary, I hope!) SSH host key into user data with a certain format. To support the new image it would just need to change the format a little, although I'm still dubious about the practice of putting a host key into the user data in the first place. I don't think anything else would need to change.
