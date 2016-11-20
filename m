From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] SpiderMonkey cleanup
Date: Sun, 20 Nov 2016 23:10:22 +0000
Message-ID: <20586.c261813671@nixpkgs.nixlore.dev>
In-Reply-To: <20586@nixpkgs.nixlore.dev>
References: <20586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20586#issuecomment-261813671
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I remember now that I've actually decided to leave `spidermonkey` attribute for those applications which use it as a subprocess -- JS is a somewhat stable language, compared to internal SpiderMonkey APIs.
