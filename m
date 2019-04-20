From: "illegalprime" <illegalprime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP] gcc: put target-specific libs in lib output
Date: Sat, 20 Apr 2019 00:44:49 +0000
Message-ID: <58606.c485044998@nixpkgs.nixlore.dev>
In-Reply-To: <58606@nixpkgs.nixlore.dev>
References: <58606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58606#issuecomment-485044998
X-GitHub-Login: illegalprime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thinking about this a bit more, maybe if we only strip on the `lib` & `bin` outputs of gcc (to avoid the dependency on glibc-dev)?
I don't know how to do that though
