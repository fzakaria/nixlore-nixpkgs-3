From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: go-ipfs can't get a MIME type list
Date: Sun, 20 Jan 2019 08:52:10 +0000
Message-ID: <53550.c455848479@nixpkgs.nixlore.dev>
In-Reply-To: <53550@nixpkgs.nixlore.dev>
References: <53550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53550#issuecomment-455848479
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, I patched the go library and rebuilt go-ipfs but the mimetype is still not correctly assigned.
@yvt are we sure that's function ipfs uses to get mimetypes? Something else must be missing.
