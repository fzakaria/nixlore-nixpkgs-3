From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] conky: added double buffer support
Date: Mon, 27 Jun 2016 12:23:37 +0000
Message-ID: <16515.c228730590@nixpkgs.nixlore.dev>
In-Reply-To: <16515@nixpkgs.nixlore.dev>
References: <16515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16515#issuecomment-228730590
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! I've encountered this in a similar setup, but was to lazy to
debug it. I just changed by background to black :]

I think it should say

`+, doubleBufferSupport ? x11Support`

Other that that, looks good to me.
