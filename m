From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libglvnd broken on darwin
Date: Thu, 23 May 2019 17:45:45 +0000
Message-ID: <61921.c495317607@nixpkgs.nixlore.dev>
In-Reply-To: <61921@nixpkgs.nixlore.dev>
References: <61921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61921#issuecomment-495317607
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It can be more complicated, maybe you want to do a for loop to look for files to patch, and you don't want to do any of that on Darwin. Could we have a bool variable within the `addOpenGLRunpath` package like `.needed`?
