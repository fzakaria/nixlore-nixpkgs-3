From: "tilpner" <tilpner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goxel: init at 0.7.2
Date: Mon, 15 Jan 2018 06:14:20 +0000
Message-ID: <33882.c357591586@nixpkgs.nixlore.dev>
In-Reply-To: <33882@nixpkgs.nixlore.dev>
References: <33882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33882#issuecomment-357591586
X-GitHub-Login: tilpner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found someone to build this on darwin, but it doesn't find argp.h, even after adding gnulib to buildInputs. It's probably better for someone on darwin to fix this, I've removed the platform for now.

Ready to merge now! :)
