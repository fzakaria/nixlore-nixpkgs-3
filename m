From: "jasom" <jasom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tigervnc references /usr/bin/ssh for launching tunnel
Date: Tue, 05 Sep 2017 21:58:10 +0000
Message-ID: <29003.c327315499@nixpkgs.nixlore.dev>
In-Reply-To: <29003@nixpkgs.nixlore.dev>
References: <29003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29003#issuecomment-327315499
X-GitHub-Login: jasom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vyp It's documented in the tigervnc manpage for vncviewer.

I'm 99% certain it's not in that Java file, but in this C++ file:

https://github.com/TigerVNC/tigervnc/blob/82e753d4e1928342c82cc7b82e854aa2666d1145/vncviewer/vncviewer.cxx#L422
