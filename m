From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Mesa updates! 10.2.9 -> 10.4.4
Date: Mon, 16 Feb 2015 21:14:48 +0000
Message-ID: <6367.c74573429@nixpkgs.nixlore.dev>
In-Reply-To: <6367@nixpkgs.nixlore.dev>
References: <6367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6367#issuecomment-74573429
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I'm sorry, it got moved to the main output. Still, the main point is that e.g. my main system is using a different libEGL (provided by nvidia). Therefore the EGL search patch shouldn't be hardcoded under $(libdir) but under ${driverLink}.
