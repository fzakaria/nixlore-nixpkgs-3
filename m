From: "mjhoy" <mjhoy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: journalctl accessing container logs
Date: Thu, 28 Jan 2016 21:33:13 +0000
Message-ID: <12658.c176430015@nixpkgs.nixlore.dev>
In-Reply-To: <12658@nixpkgs.nixlore.dev>
References: <12658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12658#issuecomment-176430015
X-GitHub-Login: mjhoy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

qknight just figured it out on IRC... the -M option can take a container name, so journalctl -M `<container-name>` -u `<container-service>` works! Closing.
