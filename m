From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt55.qtbase: use more system libraries
Date: Thu, 31 Mar 2016 18:42:43 +0000
Message-ID: <14340.c204071782@nixpkgs.nixlore.dev>
In-Reply-To: <14340@nixpkgs.nixlore.dev>
References: <14340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14340#issuecomment-204071782
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't understand why the closure size goes up. Without `-system-harfbuzz`, Qt includes its own copy of harfbuzz, which should surely increase the closure size, right?
