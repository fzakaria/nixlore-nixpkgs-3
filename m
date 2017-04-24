From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix makewrapper unsupported args
Date: Mon, 24 Apr 2017 18:11:22 +0000
Message-ID: <25185.c296775891@nixpkgs.nixlore.dev>
In-Reply-To: <25185@nixpkgs.nixlore.dev>
References: <25185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25185#issuecomment-296775891
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure, but the point of staging is to queue up mass rebuilds so they cancel out a bit for master. There is something about not just merging any old untested thing to staging, but I think that means test locally. This stuff indeed ought to be documented better :).
