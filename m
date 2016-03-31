From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt55.qtbase: use more system libraries
Date: Thu, 31 Mar 2016 18:43:35 +0000
Message-ID: <14340.c204072023@nixpkgs.nixlore.dev>
In-Reply-To: <14340@nixpkgs.nixlore.dev>
References: <14340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14340#issuecomment-204072023
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It links it statically, dropping everything that it doesn't need -- I think this is the reason.
