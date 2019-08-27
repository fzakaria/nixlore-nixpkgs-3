From: "markus1189" <markus1189@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Brave and Chromium unresponsive : possibly graphical issue
Date: Tue, 27 Aug 2019 06:16:11 +0000
Message-ID: <63968.c525155093@nixpkgs.nixlore.dev>
In-Reply-To: <63968@nixpkgs.nixlore.dev>
References: <63968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63968#issuecomment-525155093
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@alexameen can you try if running chromium with `LIBGL_DRI3_DISABLE=1 chromium` from a terminal solves the problem for you?
