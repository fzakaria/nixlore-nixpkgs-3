From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [meta] The perfect ruby development platforms
Date: Tue, 15 Mar 2016 21:49:36 +0000
Message-ID: <13945.c197039718@nixpkgs.nixlore.dev>
In-Reply-To: <13945@nixpkgs.nixlore.dev>
References: <13945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13945#issuecomment-197039718
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll need to continue reading the rest of your post, but this bit:

> I need to gem install bundler in each project because nixos.bundler is tied to a specific ruby version

I believe that, at some point, I had `bundler` set up so that it wasn't tied to a particular Ruby, and then someone complained that it ought to work without a Ruby on `$PATH`, and then it was subsequently changed. I'm kind of 50/50 on that decision...
