From: "sondr3" <sondr3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hugo: 0.50 -> 0.54.0
Date: Thu, 14 Mar 2019 14:14:05 +0000
Message-ID: <55915.c472875263@nixpkgs.nixlore.dev>
In-Reply-To: <55915@nixpkgs.nixlore.dev>
References: <55915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55915#issuecomment-472875263
X-GitHub-Login: sondr3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How are you installing the package? I just tried again on both my machines and a Docker image and it worked on all of them. The error also stems from one of the source files, which is strange as it means that there's something missing in the source code and not directly a build issue. In any case, this'll probably get resolved by #57080.
