From: "CestDiego" <CestDiego@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix scrolling with UTF-8 characters in Conky
Date: Thu, 03 Sep 2015 05:02:43 +0000
Message-ID: <9417.c137332838@nixpkgs.nixlore.dev>
In-Reply-To: <9417@nixpkgs.nixlore.dev>
References: <9417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9417#issuecomment-137332838
X-GitHub-Login: CestDiego
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just to update, with newest conky-1.10 release this patch no longer works because it's meant for scroll.c, but in the new release they changed it to be coded in C++. The scrolling with UTF8 issue still persists though
