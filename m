From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RStudio fails to build
Date: Sat, 29 Apr 2017 11:50:28 +0000
Message-ID: <25315.c298164257@nixpkgs.nixlore.dev>
In-Reply-To: <25315@nixpkgs.nixlore.dev>
References: <25315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25315#issuecomment-298164257
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`git bisect` points to d16c38a260ef41ae648f994918f491437fb7c75c as the change where the build starts failing. I would guess that RStudio 0.98.110 which seems quite old is in some way incompatible with the new R version.
