From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wkhtmltopdf build failed on darwin
Date: Sun, 25 Mar 2018 20:53:31 +0000
Message-ID: <11861.c376002554@nixpkgs.nixlore.dev>
In-Reply-To: <11861@nixpkgs.nixlore.dev>
References: <11861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11861#issuecomment-376002554
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On the plus side, Chromium can now do everything that wkhtmltopdf can, and it does build. You can ask it from CLI to headlessly save to PDF, and there's a whole API that you can access with e.g. puppeteer.
