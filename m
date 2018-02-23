From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sage: explicitly use gfortran6
Date: Fri, 23 Feb 2018 18:36:19 +0000
Message-ID: <35404.c368099225@nixpkgs.nixlore.dev>
In-Reply-To: <35404@nixpkgs.nixlore.dev>
References: <35404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35404#issuecomment-368099225
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I made sure that I can reproduce the failure and that reverting to gfortran6 fixes it.
