From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wordgrinder: init at 0.6
Date: Tue, 29 Nov 2016 06:41:16 +0000
Message-ID: <20607.c263489659@nixpkgs.nixlore.dev>
In-Reply-To: <20607@nixpkgs.nixlore.dev>
References: <20607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20607#issuecomment-263489659
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does not build yet, as lua5.2 is not found. Can someone help me? I'm not sure why it isn't found here...

It seems that wordgrinder makefile is making [some assumptions about where to find lua](https://github.com/davidgiven/wordgrinder/blob/master/Makefile#L38-L39). Setting the correct environment variables might fix the problem.
