From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql: Fix use with extensions
Date: Fri, 02 Sep 2016 18:08:06 +0000
Message-ID: <17838.c244447952@nixpkgs.nixlore.dev>
In-Reply-To: <17838@nixpkgs.nixlore.dev>
References: <17838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17838#issuecomment-244447952
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK with me. It would be nicer to hard-code the paths directly in the executables, but that might be complicated if they use the same path for things that we split now...
