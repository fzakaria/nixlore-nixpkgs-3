From: "roblabla" <roblabla@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bundler_HEAD: hash problems due to #8567
Date: Sun, 04 Oct 2015 23:33:42 +0000
Message-ID: <9005.c145402272@nixpkgs.nixlore.dev>
In-Reply-To: <9005@nixpkgs.nixlore.dev>
References: <9005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9005#issuecomment-145402272
X-GitHub-Login: roblabla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just made bundix use default ruby instead of forcing ruby-2.1, and it installed without trouble. I guess the difference between ruby-2.1 and ruby-2.2 changes the hash somehow ?
