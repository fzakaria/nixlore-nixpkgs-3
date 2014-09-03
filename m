From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Install runtime executables for k3b.
Date: Wed, 03 Sep 2014 07:12:20 +0000
Message-ID: <3729.c54259993@nixpkgs.nixlore.dev>
In-Reply-To: <3729@nixpkgs.nixlore.dev>
References: <3729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3729#issuecomment-54259993
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this version is way milder than #2039 because it doesn't alter path, just puts packages into profile. If there are setuid wrappers, they are used.
