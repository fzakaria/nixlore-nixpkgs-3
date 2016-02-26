From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Deprecate `loaOf`
Date: Fri, 26 Feb 2016 21:28:45 +0000
Message-ID: <1800.c189489228@nixpkgs.nixlore.dev>
In-Reply-To: <1800@nixpkgs.nixlore.dev>
References: <1800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1800#issuecomment-189489228
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The file systems and users/groups are used in a lot of places in NixOS. It would be a lot of work to change them, but possible. Personally I like having the list / attribute set choice, and now we have `loeOf` as well, and maybe a `loaoeOf` is in the future.

I still wonder what @shlevy meant by "doesn't merge well", as that seems to be the key point.
