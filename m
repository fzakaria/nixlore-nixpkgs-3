From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchFromGitHub fails when the repo starts with "dot"
Date: Fri, 14 Feb 2020 23:19:20 +0000
Message-ID: <80109.c586516073@nixpkgs.nixlore.dev>
In-Reply-To: <80109@nixpkgs.nixlore.dev>
References: <80109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80109#issuecomment-586516073
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see a hint:
```
hint: Pass stripRoot=false; to fetchzip to assume flat list of files.
```
and when I apply that hint, the tarball is unpacked and there is no error. Is that workaround fine for you?
