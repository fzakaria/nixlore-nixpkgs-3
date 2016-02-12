From: "mdorman" <mdorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Grub config corrupted rendering system unbootable
Date: Fri, 12 Feb 2016 12:21:17 +0000
Message-ID: <12949.c183301807@nixpkgs.nixlore.dev>
In-Reply-To: <12949@nixpkgs.nixlore.dev>
References: <12949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12949#issuecomment-183301807
X-GitHub-Login: mdorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I should also be clear: there was an element of pilot error here, in that it does spew a bunch of complaints about concatenating an undefined variable, which should have given me pause (which should be easy for anyone to verify).  While that means that the hour I spent recovering is clearly on me, the change still needs to be reverted.
