From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oblogout: init at 0.2
Date: Thu, 20 Oct 2016 10:37:18 +0000
Message-ID: <19667.c255070948@nixpkgs.nixlore.dev>
In-Reply-To: <19667@nixpkgs.nixlore.dev>
References: <19667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19667#issuecomment-255070948
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have solved that by providing the possibility of configuring `oblogout` with a set of configuration options `programs.oblogout` which is used to create a `/etc/oblogout.conf`.
