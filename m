From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lua fails to build when cross-compiling
Date: Sat, 17 Aug 2019 20:18:36 +0000
Message-ID: <66742.c522267671@nixpkgs.nixlore.dev>
In-Reply-To: <66742@nixpkgs.nixlore.dev>
References: <66742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66742#issuecomment-522267671
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nmap: luajit fully supports 5.1 version of the language, though it does now have some features from later versions &ndash; I suppose that's why it won't (directly) work there.
