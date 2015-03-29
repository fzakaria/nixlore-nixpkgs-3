From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't create iso for offline installation
Date: Sun, 29 Mar 2015 06:47:41 +0000
Message-ID: <7059.c87364423@nixpkgs.nixlore.dev>
In-Reply-To: <7059@nixpkgs.nixlore.dev>
References: <7059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7059#issuecomment-87364423
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is a isoImage.includeSystemBuildDependencies option to include various build dependencies in the image. It is explicitly created for offline installation (but has some image size cost, of course).
