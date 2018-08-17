From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hisat2: init 2.1.0
Date: Fri, 17 Aug 2018 13:04:47 +0000
Message-ID: <45102.c413858812@nixpkgs.nixlore.dev>
In-Reply-To: <45102@nixpkgs.nixlore.dev>
References: <45102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45102#issuecomment-413858812
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry keep getting the platforms slightly wrong, seems it assumes sse so has to be x86. I've tried to restrict to x86 linux only, is this the cleanest way?
