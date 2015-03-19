From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Some trivial enhancements to startkde
Date: Thu, 19 Mar 2015 14:14:36 +0000
Message-ID: <6891.c83594159@nixpkgs.nixlore.dev>
In-Reply-To: <6891@nixpkgs.nixlore.dev>
References: <6891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6891#issuecomment-83594159
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree we need to fix the `kdostartupconfig5` path. I don't want to make the shell changes because this is just a modified version of the script provided by upstream. Yes, "quotes should always be there," but if upstream _wants_ weird stuff to happen, I want weird stuff to happen. I think the `GenericConfigLocation` change is OK, though.
