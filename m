From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bundler hash error on 15.09
Date: Wed, 13 Jan 2016 20:46:01 +0000
Message-ID: <12370.c171427248@nixpkgs.nixlore.dev>
In-Reply-To: <12370@nixpkgs.nixlore.dev>
References: <12370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12370#issuecomment-171427248
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the right solution, @cstrahan / @pikajude, is to stop using `leaveDotGit` and patch out the parts that look for the git metadata.
