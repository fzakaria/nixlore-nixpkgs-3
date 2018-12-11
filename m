From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jdk11_headless: fix the build on amd64
Date: Tue, 11 Dec 2018 07:25:21 +0000
Message-ID: <51860.c446099014@nixpkgs.nixlore.dev>
In-Reply-To: <51860@nixpkgs.nixlore.dev>
References: <51860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51860#issuecomment-446099014
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Couldn't this use `configureFlags` instead of stringing the bash array together directly? That would seem a bit less error prone if possible.
