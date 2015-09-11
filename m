From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go: 1.5 darwin
Date: Fri, 11 Sep 2015 20:25:49 +0000
Message-ID: <9558.c139654118@nixpkgs.nixlore.dev>
In-Reply-To: <9558@nixpkgs.nixlore.dev>
References: <9558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9558#issuecomment-139654118
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's a bit of a hack but this fixes cgo building on OSX. @pesterhazy want to give it another shot at this branch ?

I'm sure there is a better way to bring the dsymutil tool into the environment. If anyone has suggestions I'm happy to make the changes.
