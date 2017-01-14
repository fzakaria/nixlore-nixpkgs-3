From: "johbo" <johbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Darwin gtk quartz follow up
Date: Sat, 14 Jan 2017 16:40:41 +0000
Message-ID: <21883.c272635612@nixpkgs.nixlore.dev>
In-Reply-To: <21883@nixpkgs.nixlore.dev>
References: <21883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21883#issuecomment-272635612
X-GitHub-Login: johbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some binaries need `DYLD_FRAMEWORK_PATH=/System/Library/Frameworks` set as a workaround for #12346
