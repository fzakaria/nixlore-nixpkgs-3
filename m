From: "NilsIrl" <NilsIrl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Remove useless dont_clobber_environment.patch for Godot
Date: Sat, 19 Oct 2019 11:07:43 +0000
Message-ID: <66349.c544129675@nixpkgs.nixlore.dev>
In-Reply-To: <66349@nixpkgs.nixlore.dev>
References: <66349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66349#issuecomment-544129675
X-GitHub-Login: NilsIrl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How does it do it though?

I'm no python expert but from what I can tell the patch effectively does nothing, it just changes the way environment variables are passed through.

The patch adds env vars in a loop when before it does it sequentially.
