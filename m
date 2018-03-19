From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] Move to libglvnd for OpenGL
Date: Mon, 19 Mar 2018 18:15:01 +0000
Message-ID: <37369.c374313103@nixpkgs.nixlore.dev>
In-Reply-To: <37369@nixpkgs.nixlore.dev>
References: <37369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37369#issuecomment-374313103
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@oxij After some thought this doesn't always help with non-NixOS even for "modern drivers" case because host and nixpkgs `libc`/`libstdc++` can be of different versions (which I completely forgot). Nothing short of `libcapsule`/`dlmopen` would help.
